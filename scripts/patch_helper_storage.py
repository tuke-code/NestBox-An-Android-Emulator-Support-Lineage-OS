"""NestBox patch for Wayondroid's helper (a45f80b): a machine does not need its images once unpacked.

system.img and vendor.img (1.8 to 2.7 GB) stayed next to the root file system unpacked from them.
NestBox deletes them after the first complete boot and leaves nestbox.unpacked; with it the helper
keeps the unpacked system, whatever its stamp of the images says, and never starts over (which
would erase the machine's data first).

Usage: python3 scripts/patch_helper_storage.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

path = os.path.join(sys.argv[1], "rootless/rootless_prep.cpp")
s = open(path, encoding="utf-8").read()
if "nestbox.unpacked" in s:
    raise SystemExit("already patched: " + path)
old = "bool extract_rootfs(const Layout& l, std::string* error) {\n"
if s.count(old) != 1:
    raise SystemExit("extract_rootfs not found")
s = s.replace(old, old + "    if (is_regular_file(l.instance + \"/nestbox.unpacked\") && is_regular_file(l.rootfs + \"/system/bin/init\")) return true;\n", 1)
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
