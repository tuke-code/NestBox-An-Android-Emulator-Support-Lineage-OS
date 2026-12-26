r"""NestBox patch for Wayondroid's guest gralloc (a45f80b): video buffers with GPU acceleration.

gfxstream's Vulkan host has no Android format for YUV images: it asks the phone for a buffer of
format 0, gets none, and aborts, and the machine ends with "The GPU server exited (134)" as soon
as an app decodes a video. So YUV buffers no longer reach it. The guest still gets its YUV planes,
in shared memory. If the GPU will read the buffer too, the host image is RGBA (and the handle says
so to the guest's Vulkan driver), and unlocking after a write converts the frame. BT.709 from 720
lines up, BT.601 below, limited range: gralloc is not told the real one.

Usage: python3 scripts/patch_helper_video.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

root = sys.argv[1]


def patch(rel, edits):
    path = os.path.join(root, rel)
    s = open(path, encoding="utf-8").read()
    if "nb_yuv" in s:
        raise SystemExit("already patched: " + path)
    for old, new in edits:
        if s.count(old) != 1:
            raise SystemExit("%s: expected one match for:\n%s" % (path, old))
        s = s.replace(old, new, 1)
    open(path, "w", encoding="utf-8", newline="\n").write(s)
    print("patched", path)


CONVERT = r'''
/* ---- nb_yuv: YUV buffers (NestBox, see scripts/patch_helper_video.py) ----
 * cb->pad2 holds the YUV format asked for. The planes start at yuv_offset(): behind the RGBA
 * pixels if the host has an image, else at 0. */
#define USAGE_GPU_IMAGE (0xf00u | USAGE_HW_FB)

static uint32_t rgba_size(uint32_t w, uint32_t h) { return (w * h * 4 + 4095) & ~4095u; }

static uint32_t yuv_offset(const cb_handle* cb) {
    return cb->pad2 && cb->format == FMT_RGBA_8888 ? rgba_size(width_of(cb), height_of(cb)) : 0;
}

static void yuv_planes(const cb_handle* cb, struct vine_ycbcr* out) {
    uint8_t* y = (uint8_t*)(uintptr_t)cb->bufferPtr64 + yuv_offset(cb);
    uint32_t h = height_of(cb), s = cb->stride;
    memset(out, 0, sizeof *out);
    out->y = y;
    out->ystride = s;
    if (cb->pad2 == FMT_YV12) {
        uint32_t cs = (s / 2 + 15) & ~15u;
        out->cr = y + s * h;
        out->cb = y + s * h + cs * ((h + 1) / 2);
        out->cstride = cs;
        out->chroma_step = 1;
    } else {
        out->cb = y + s * h;
        out->cr = y + s * h + 1;
        out->cstride = s;
        out->chroma_step = 2;
    }
}

static uint8_t clamp8(int v) { return v < 0 ? 0 : v > 255 ? 255 : (uint8_t)v; }

static void yuv_to_rgba(const cb_handle* cb) {
    struct vine_ycbcr p;
    yuv_planes(cb, &p);
    const uint32_t w = width_of(cb), h = height_of(cb);
    /* times 64: V to red, U and V to green, U to blue */
    const int hd = h >= 720, rv = hd ? 115 : 102, gu = hd ? 14 : 25, gv = hd ? 34 : 52, bu = hd ? 135 : 129;
    for (uint32_t j = 0; j < h; ++j) {
        const uint8_t* y = (const uint8_t*)p.y + j * p.ystride;
        const uint8_t* u = (const uint8_t*)p.cb + j / 2 * p.cstride;
        const uint8_t* v = (const uint8_t*)p.cr + j / 2 * p.cstride;
        uint8_t* d = (uint8_t*)(uintptr_t)cb->bufferPtr64 + (size_t)j * w * 4;
        uint32_t i = 0;
        /* 16 pixels take 8 chroma samples: 16 bytes of NV12, which end inside the row */
        for (; i + 16 <= w; i += 16) {
            uint8x8_t u8, v8;
            if (p.chroma_step == 2) {
                const uint8x8x2_t uv = vld2_u8(u + i);
                u8 = uv.val[0];
                v8 = uv.val[1];
            } else {
                u8 = vld1_u8(u + i / 2);
                v8 = vld1_u8(v + i / 2);
            }
            const uint8x8x2_t uu = vzip_u8(u8, u8), vv = vzip_u8(v8, v8);
            for (int k = 0; k < 2; ++k) {
                const int16x8_t c = vmulq_n_s16(vreinterpretq_s16_u16(vsubl_u8(vld1_u8(y + i + 8 * k), vdup_n_u8(16))), 75);
                const int16x8_t cu = vreinterpretq_s16_u16(vsubl_u8(uu.val[k], vdup_n_u8(128)));
                const int16x8_t cv = vreinterpretq_s16_u16(vsubl_u8(vv.val[k], vdup_n_u8(128)));
                uint8x8x4_t o;
                o.val[0] = vqrshrun_n_s16(vqaddq_s16(c, vmulq_n_s16(cv, (int16_t)rv)), 6);
                o.val[1] = vqrshrun_n_s16(vqsubq_s16(c, vaddq_s16(vmulq_n_s16(cu, (int16_t)gu), vmulq_n_s16(cv, (int16_t)gv))), 6);
                o.val[2] = vqrshrun_n_s16(vqaddq_s16(c, vmulq_n_s16(cu, (int16_t)bu)), 6);
                o.val[3] = vdup_n_u8(255);
                vst4_u8(d + 4 * (i + 8 * k), o);
            }
        }
        for (; i < w; ++i) {
            const int c = 75 * (y[i] - 16) + 32, cu = u[i / 2 * p.chroma_step] - 128, cv = v[i / 2 * p.chroma_step] - 128;
            d[4 * i] = clamp8((c + rv * cv) >> 6);
            d[4 * i + 1] = clamp8((c - gu * cu - gv * cv) >> 6);
            d[4 * i + 2] = clamp8((c + bu * cu) >> 6);
            d[4 * i + 3] = 255;
        }
    }
}

'''

patch("rootless/gralloc_gpu.c", [
    ("#include <errno.h>\n", "#include <arm_neon.h>\n#include <errno.h>\n"),
    ("int vine_gpu_alloc(int w, int h, int format, int usage, const void** handle, int* stride) {\n",
     CONVERT.lstrip("\n") + "int vine_gpu_alloc(int w, int h, int format, int usage, const void** handle, int* stride) {\n"),
    ("    uint32_t s, size, target = PIPE_TEXTURE_2D,",
     "    uint32_t yuv = 0; /* nb_yuv */\n    uint32_t s, size, target = PIPE_TEXTURE_2D,"),
    ("        s = (w + 15) & ~15u;\n        size = s * h + 2 * (((s / 2 + 15) & ~15u) * ((h + 1) / 2));\n",
     "        s = (w + 15) & ~15u;\n        size = s * h + 2 * (((s / 2 + 15) & ~15u) * ((h + 1) / 2));\n"
     "        yuv = (uint32_t)format;\n"
     "        if ((uint32_t)usage & USAGE_GPU_IMAGE) {\n"
     "            size += rgba_size(w, h);\n"
     "            format = FMT_RGBA_8888;\n"
     "        } else {\n"
     "            /* only the CPU looks at it: plain shared memory */\n"
     "            size = (size + 4095) & ~4095u;\n"
     "            target = PIPE_BUFFER;\n"
     "            bind = BIND_LINEAR;\n"
     "            width = size;\n"
     "            height = 1;\n"
     "            format = FMT_BLOB;\n"
     "        }\n"
     "        format_info(format, &fi);\n"),
    ("    if (usage & (USAGE_HW_COMPOSER | USAGE_HW_FB)) bind |= BIND_SCANOUT;\n",
     "    if (target != PIPE_BUFFER && (usage & (USAGE_HW_COMPOSER | USAGE_HW_FB))) bind |= BIND_SCANOUT;\n"),
    ("    cb->stride = s;\n", "    cb->stride = s;\n    cb->pad2 = yuv;\n"),
    ("static int transfer(cb_handle* cb, int to_host) {\n",
     "static int transfer(cb_handle* cb, int to_host) {\n"
     "    if (cb->pad2) { /* nb_yuv: the planes are shared memory; the host only gets RGBA */\n"
     "        if (!to_host || cb->format != FMT_RGBA_8888) return 0;\n"
     "        yuv_to_rgba(cb);\n"
     "        uint32_t req[12] = {2, cb->hostHandle, 1, 0, 0, width_of(cb), height_of(cb), width_of(cb) * 4};\n"
     "        return request(req, NULL, NULL);\n"
     "    }\n"),
    ("    *vaddr = (void*)(uintptr_t)cb->bufferPtr64;\n",
     "    *vaddr = (uint8_t*)(uintptr_t)cb->bufferPtr64 + yuv_offset(cb);\n"),
    ("    if (r) return r;\n    uint8_t* y = p;\n",
     "    if (r) return r;\n    if (cb->pad2) {\n        yuv_planes(cb, out);\n        return 0;\n    }\n    uint8_t* y = p;\n"),
])

patch("CMakeLists.txt", [(
    "target_compile_options(vine_gralloc PRIVATE -fvisibility=hidden)\n",
    "target_compile_options(vine_gralloc PRIVATE -fvisibility=hidden -O2) # nb_yuv: converts video frames\n",
)])
