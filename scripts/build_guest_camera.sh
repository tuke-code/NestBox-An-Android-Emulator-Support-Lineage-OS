#!/bin/bash
# Builds NestBox's camera driver for inside a machine (scripts/guest_camera) into
# app/src/main/assets/guest/common/system/bin/nestbox-camera.
# Android's camera interface files (Apache-2.0) are downloaded into build/aosp-camera once.
#
# Usage: scripts/build_guest_camera.sh <android-sdk-dir>
set -euo pipefail
SDK="$1"
HERE="$(cd "$(dirname "$0")" && pwd)"
W="$HERE/../build/aosp-camera"
DST="$HERE/../app/src/main/assets/guest/common/system/bin"
NDK="$SDK/ndk/28.2.13676358/toolchains/llvm/prebuilt"
BIN="$NDK/windows-x86_64/bin"
[ -d "$BIN" ] || BIN="$NDK/linux-x86_64/bin"
HDR="$SDK/platforms/android-35/optional/libbinder_ndk_cpp"

if [ ! -f "$W/done" ]; then
  rm -rf "$W"; mkdir -p "$W"
  B=https://android.googlesource.com/platform
  R=refs/tags/android-13.0.0_r1
  get() { mkdir -p "$W/$1"; curl -sfL --retry 3 -m 120 "$B/$2/+archive/$R/$3.tar.gz" -o "$W/$1.tgz"; tar xzmf "$W/$1.tgz" -C "$W/$1"; }
  get camera hardware/interfaces camera & get graphics hardware/interfaces graphics/common/aidl &
  get common hardware/interfaces common & get metadata system/media camera/include
  wait
  mkdir -p "$W/api" "$W/cpp" "$W/h"
  roots=(camera/common/aidl/aidl_api/android.hardware.camera.common/1
    camera/device/aidl/aidl_api/android.hardware.camera.device/1
    camera/metadata/aidl/aidl_api/android.hardware.camera.metadata/1
    camera/provider/aidl/aidl_api/android.hardware.camera.provider/1
    common/aidl/aidl_api/android.hardware.common/2
    common/fmq/aidl/aidl_api/android.hardware.common.fmq/1
    graphics/aidl_api/android.hardware.graphics.common/3)
  for r in "${roots[@]}"; do cp -r "$W/$r/android" "$W/api/"; done
  cd "$W/api"
  aidl="$SDK/build-tools/35.0.0/aidl"
  for r in "${roots[@]}"; do
    mapfile -t files < <(cd "$W/$r" && find ./android -name "*.aidl")
    # aidl.exe only knows its own import folder by backslashes
    [ -f "$aidl.exe" ] && files=("${files[@]//\//\\}")
    MSYS2_ARG_CONV_EXCL='*' "$aidl" --lang=ndk --structured --stability vintf --min_sdk_version 33 \
      --version "${r##*/}" --hash "$(tail -1 "$W/$r/.hash")" -I. -o ../cpp -h ../h "${files[@]}"
  done
  touch "$W/done"
fi

cd "$W"
CXX=("$BIN/clang++" --target=aarch64-linux-android33 -std=c++20 -O2 -fPIC -fvisibility=hidden -ffunction-sections
  -fno-rtti -Wall -Werror=return-type -I"$HERE/guest_camera/include" -Ih -Imetadata -I"$HDR")
mkdir -p obj lib
# Link-time stand-ins: the NDK's libbinder_ndk and libnativewindow lack a few functions every Android's
# have, and it has no libcamera_metadata. At run time the guest's own libraries are used.
SYS="$NDK/$(basename "$(dirname "$BIN")")/sysroot/usr/lib/aarch64-linux-android/33"
stub() { # <library> <additional functions>
  { [ ! -f "$SYS/$1.so" ] || "$BIN/llvm-nm" -D --defined-only --format=just-symbols "$SYS/$1.so" | tr -d '\r' | sed 's/@.*//'; printf '%s\n' "${@:2}"; } |
    sort -u | sed 's/.*/void &(void) {}/' > "obj/$1.c"
  "$BIN/clang" --target=aarch64-linux-android33 -w -fno-builtin -shared -nostdlib -Wl,-soname,"$1.so" -o "lib/$1.so" "obj/$1.c"
}
stub libbinder_ndk AIBinder_markVintfStability AServiceManager_addService ABinderProcess_setThreadPoolMaxThreadCount \
  ABinderProcess_startThreadPool ABinderProcess_joinThreadPool
stub libnativewindow AHardwareBuffer_createFromHandle
stub libcamera_metadata allocate_camera_metadata free_camera_metadata add_camera_metadata_entry sort_camera_metadata \
  get_camera_metadata_size get_camera_metadata_entry_count get_camera_metadata_ro_entry validate_camera_metadata_structure
if [ ! -f obj/api.a ]; then
  # eight files at a time
  find cpp -name "*.cpp" | while read -r f; do echo "$f"; done > obj/list
  n=0
  while read -r f; do
    "${CXX[@]}" -w -c "$f" -o "obj/$(echo "${f#cpp/}" | tr / _).o" &
    n=$((n + 1)); [ $((n % 8)) = 0 ] && wait
  done < obj/list
  wait
  "$BIN/llvm-ar" rcs obj/api.a obj/*.o
fi
"${CXX[@]}" -fno-exceptions -c "$HERE/guest_camera/camera.cpp" -o obj/camera.obj
mkdir -p "$DST"
"$BIN/clang++" --target=aarch64-linux-android33 -static-libstdc++ -pie -Wl,--gc-sections -Wl,-z,max-page-size=16384 \
  -o obj/nestbox-camera obj/camera.obj obj/api.a \
  lib/libbinder_ndk.so lib/libnativewindow.so lib/libcamera_metadata.so -llog
"$BIN/llvm-strip" -o "$DST/nestbox-camera" obj/nestbox-camera
echo "built $(stat -c %s "$DST/nestbox-camera") bytes at assets/guest/common/system/bin/nestbox-camera"
