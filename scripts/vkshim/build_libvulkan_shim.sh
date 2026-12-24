#!/usr/bin/env bash
# Builds the libvulkan.so forwarder that is bundled in jniLibs/arm64-v8a.
# It forwards every Vulkan entry point gfxstream asks for to the phone's real
# loader, dlopen'd by absolute path (the app's LD_LIBRARY_PATH can otherwise
# resolve "libvulkan.so" to the guest's copy, whose symbols do not load).
set -e
NDK=${1:?usage: build_libvulkan_shim.sh <ndk-dir>}
TC="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin"
OUT=$(cd "$(dirname "$0")" && pwd)
"$TC/aarch64-linux-android29-clang" -fPIC -O2 -shared -o "$OUT/libvulkan.so" \
    "$OUT/vkshim.c" "$OUT/vkshim.S" -Wl,-soname,libvulkan.so -ldl -llog
echo "wrote $OUT/libvulkan.so"