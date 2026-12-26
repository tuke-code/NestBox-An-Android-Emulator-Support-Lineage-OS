"""NestBox patch for Wayondroid's helper (a45f80b): NestBox's own name for the guest's platform.

Android looks for its hardware libraries as <kind>.<ro.board.platform>.so, and the ROMs carry
theirs as <kind>.waydroid.so. NestBox sets ro.board.platform=nestbox (Spoof.kt), so every such
library gets a <kind>.nestbox.so link beside it.

Usage: python3 scripts/patch_helper_names.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

path = os.path.join(sys.argv[1], "rootless/rootless_prep.cpp")
s = open(path, encoding="utf-8").read()
if "nb_link_hals" in s:
    raise SystemExit("already patched: " + path)
at = "bool nb_apply_overlay(const Layout& l, std::string* error) {\n    const std::string R = l.rootfs;\n"
if s.count(at) != 1:
    raise SystemExit("nb_apply_overlay not found (scripts/patch_helper.py goes first)")
new = '''// <kind>.nestbox.so -> <kind>.waydroid.so, for ro.board.platform=nestbox (scripts/patch_helper_names.py)
bool nb_link_hals(const std::string& dir, std::string* error) {
    DIR* d = opendir(dir.c_str());
    if (!d) return true;
    std::vector<std::string> names;
    while (const dirent* e = readdir(d)) names.emplace_back(e->d_name);
    closedir(d);
    const std::string from = ".waydroid.so";
    for (const std::string& n : names) {
        if (n.size() <= from.size() || n.compare(n.size() - from.size(), from.size(), from) != 0) continue;
        const std::string link = dir + "/" + n.substr(0, n.size() - from.size()) + ".nestbox.so";
        if (symlink(n.c_str(), link.c_str()) != 0 && errno != EEXIST) return fail_errno(error, "symlink " + link);
    }
    return true;
}

'''
s = s.replace(at, new + at + '''    for (const char* hw : {"/vendor/lib/hw", "/vendor/lib64/hw"}) {
        if (!nb_link_hals(R + hw, error)) return false;
    }
''', 1)
if "#include <dirent.h>" not in s:
    s = "#include <dirent.h>\n" + s
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
