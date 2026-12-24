# libvulkan.so 转发层（实验）

`app/src/main/jniLibs/arm64-v8a/libvulkan.so` 是本目录源码编译出的**转发层**：
它把 gfxstream 需要的全部 Vulkan 入口（`names.txt`，从 libgfxstream_backend.so 提取）
转发到手机真实的 Vulkan loader，用**绝对路径** dlopen：

    /system/lib64/libvulkan.so
    /apex/com.android.vulkan/lib64/libvulkan.so
    /vendor/lib64/libvulkan.so
    ...

原因：宿主的 GPU 服务（vine_kumquat）`dlopen("libvulkan.so")` 时会先命中
LD_LIBRARY_PATH 里的 guest 副本，符号加载不出来，日志是

    VK_VERSION_1_0 check failed: vkCreateInstance not found
    The GPU server exited (139)

转发层强制走系统真 loader。日志 tag 是 `nbvk`（`try <path> -> <handle>` / `using <path>`）。

编译（生成的 .so 不进 git，jniLibs 里的都这样）：

    bash scripts/vkshim/build_libvulkan_shim.sh <ndk-dir>
    cp scripts/vkshim/libvulkan.so app/src/main/jniLibs/arm64-v8a/

如果这台机器上 GPU 仍然起不来，ModernEngine 的 GPU 回退会接管，自动用软件渲染启动。