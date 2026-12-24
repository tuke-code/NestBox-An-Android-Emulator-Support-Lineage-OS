# Mali（Mali-G615/G720）GPU 修复：kumquat 的 DMA-BUF 选择

来源：rifatrajbd/NestBox-An-Android-Emulator-Support-Lineage-OS issue #7
（"POCO X6 Pro – Mali-G615 GPU acceleration failure and proposed DMA-BUF fix"），
附件 `NestBox-Mali-GPU-Fix-v1.tar.gz` 里的 `mali-dmabuf.patch` + 预编译 `libvine_kumquat.so`。

问题：`gpu/kumquat/src/main.rs` 的 `ahb_export()` 直接取 AHardwareBuffer native_handle
的第 0 个 fd 去 dup。Mali 上这个 fd 不一定是 DMA-BUF（可能先给别的 fd），导出错对象后
gfxstream 的 GPU 服务起不来/崩。

修复：遍历 handle 的所有 fd，用 /proc/self/fd/N 的链接判断哪个是 `/dmabuf:` 或
`anon_inode:dmabuf`，只 dup 那个；找不到就报 "no DMA-BUF found"。

用法：这个补丁只对 Mali 有意义，**Adreno 上反而会崩在别的点**，所以做成单独一版：
`app/src/main/jniLibs/arm64-v8a/libvine_kumquat.so` 换成附件里 699480 字节的那个，
打出来的包就是 Nestbox-zh-0.8.0-sidebar9-maligpu.apk。仓库里默认放原始（697360）的库，
Adreno 机器用 sidebar9。

如果以后 wayondroid 把 PR #5（gfxstream R8_UNORM→RGBA8 回退，同一台 Mali-G615 的
另一处修复）合了，还需要用它的 build-gpu.sh 重编 gfxstream 才能吃到。