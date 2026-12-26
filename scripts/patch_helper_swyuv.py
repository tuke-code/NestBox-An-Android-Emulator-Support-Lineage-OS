r"""NestBox patch for Wayondroid's guest gralloc (a45f80b): video buffers without GPU acceleration.

Machines that render in software use the ROM's own gralloc.default, which only knows RGB formats.
Video decoders ask for YUV, get no buffer, and apps say the video can't be played.
Such buffers, and blobs, now use the shared-memory buffers of patch_helper_video.py, which need no
host. SwiftShader reads YV12 and YCbCr_420_888 itself. RGB buffers still go to the ROM's gralloc.

Usage: python3 scripts/patch_helper_swyuv.py <wayondroid-source>/app/src/main/cpp
Run after patch_helper_video.py.
"""
import os
import sys

root = sys.argv[1]


def patch(rel, edits):
    path = os.path.join(root, "rootless", rel)
    s = open(path, encoding="utf-8").read()
    if "nb_plain" in s:
        raise SystemExit("already patched: " + path)
    for old, new in edits:
        if s.count(old) != 1:
            raise SystemExit("%s: expected one match for:\n%s" % (path, old))
        s = s.replace(old, new, 1)
    open(path, "w", encoding="utf-8", newline="\n").write(s)
    print("patched", path)


patch("gralloc_gpu.h", [("int vine_gpu_free(const void* handle);\n", """int vine_gpu_free(const void* handle);
/* NestBox: YUV and blob buffers in shared memory, without the GPU service; -EINVAL for other formats */
int nb_plain_alloc(int w, int h, int format, int usage, const void** handle, int* stride);
int nb_plain_is(const void* handle);
""")])

patch("gralloc_gpu.c", [
    ("#include <sys/socket.h>\n", "#include <sys/socket.h>\n#include <sys/syscall.h>\n"),
    ("static void unmap(cb_handle* cb) {\n", """int nb_plain_is(const void* handle) { return from(handle) != NULL; }

int nb_plain_alloc(int w, int h, int format, int usage, const void** handle, int* stride) {
    if (format != FMT_YV12 && format != FMT_YCBCR_420_888 && format != FMT_BLOB) return -EINVAL;
    if (w <= 0 || h <= 0 || (format != FMT_BLOB && (w > 8192 || h > 8192))) return -EINVAL;
    uint64_t s = w, size = (uint64_t)w * (uint64_t)h;
    if (format != FMT_BLOB) {
        s = ((uint64_t)w + 15) & ~15ull;
        size = s * h + 2 * (((s / 2 + 15) & ~15ull) * (((uint64_t)h + 1) / 2));
    }
    size = (size + 4095) & ~4095ull;
    if (size > 0x7fffffff) return -EINVAL;
    int fd = (int)syscall(__NR_memfd_create, "gralloc", 1 /* MFD_CLOEXEC */);
    if (fd < 0) return -errno;
    int fd2 = -1;
    cb_handle* cb = NULL;
    if (ftruncate(fd, (off_t)size) || (fd2 = dup(fd)) < 0 || !(cb = calloc(1, sizeof *cb))) {
        close(fd);
        if (fd2 >= 0) close(fd2);
        return -ENOMEM;
    }
    cb->version = 12;
    cb->numFds = 2;
    cb->numInts = 17;
    cb->bufferFd = fd;
    cb->refcountFd = fd2;
    cb->usage = (uint32_t)usage & ~USAGE_GPU_ANY; /* locks never ask the host */
    cb->mmapedOffset = (uint64_t)w | (uint64_t)h << 32;
    cb->magic = CB_MAGIC;
    cb->format = FMT_BLOB;
    cb->mmapedSize = (uint32_t)size;
    cb->bufferSize = (uint32_t)size;
    cb->stride = (uint32_t)s;
    cb->pad2 = format == FMT_BLOB ? 0 : (uint32_t)format;
    *handle = cb;
    *stride = (int)s;
    return 0;
}

static void unmap(cb_handle* cb) {
"""),
])

patch("gralloc_shim.c", [
    ("static int (*real_alloc)(alloc_device_t*, int, int, int, int, buffer_handle_t*, int*);\n",
     "static int (*real_alloc)(alloc_device_t*, int, int, int, int, buffer_handle_t*, int*);\n"
     "static int (*real_free)(alloc_device_t*, buffer_handle_t);\n"),
    ("    return real_alloc(dev, w, (h + PAD_ROWS",
     "    if (!nb_plain_alloc(w, h, format, usage, handle, stride)) return 0;\n"
     "    if (format == 0x22 /* IMPLEMENTATION_DEFINED */) format = 1; /* RGBA_8888 */\n"
     "    return real_alloc(dev, w, (h + PAD_ROWS"),
    ("static int gpu_alloc(alloc_device_t* dev,",
     """static int padded_free(alloc_device_t* dev, buffer_handle_t handle) {
    return nb_plain_is(handle) ? vine_gpu_free(handle) : real_free(dev, handle);
}

static int gpu_alloc(alloc_device_t* dev,"""),
    ("            d->alloc = padded_alloc;\n",
     "            d->alloc = padded_alloc;\n            real_free = d->free;\n            d->free = padded_free;\n"),
    ("    if (gpu) return vine_gpu_register(h);", "    if (gpu || nb_plain_is(h)) return vine_gpu_register(h);"),
    ("    if (gpu) return vine_gpu_unregister(h);", "    if (gpu || nb_plain_is(h)) return vine_gpu_unregister(h);"),
    ("    if (gpu) return vine_gpu_lock(h, usage, vaddr);", "    if (gpu || nb_plain_is(h)) return vine_gpu_lock(h, usage, vaddr);"),
    ("    if (gpu) return vine_gpu_unlock(h);", "    if (gpu || nb_plain_is(h)) return vine_gpu_unlock(h);"),
    ("    if (!load()) return;\n    HMI.common", "    HMI.lock_ycbcr = shim_lock_ycbcr;\n    if (!load()) return;\n    HMI.common"),
])
