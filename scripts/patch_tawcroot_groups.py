"""NestBox patch for Wayondroid's tawcroot (a45f80b): the Groups line of /proc/<pid>/status.

An init session's Uid and Gid lines show the guest's ids, but Groups still showed the app's own
groups on the phone. logd reads that line to decide who may see the whole log, so `adb logcat`
in the guest printed nothing. A process now sees its own emulated groups. Those of other
processes are not recorded, so only the shell user (adb), whose groups are fixed, is shown with
its Android ones; the rest keep the line they had.

Usage: python3 scripts/patch_tawcroot_groups.py <wayondroid-source>/tawcroot
"""
import os
import sys

path = os.path.join(sys.argv[1], "src/namespace.c")
s = open(path, encoding="utf-8").read()
if "nb_put_groups" in s:
    raise SystemExit("already patched: " + path)


def edit(old, new):
    global s
    if s.count(old) != 1:
        raise SystemExit("%s: expected one match for:\n%s" % (path, old))
    s = s.replace(old, new, 1)


edit("/* With a fake init, /proc/<pid>/stat and status show it as pid 1 and as\n", r'''static int nb_put_groups(char *out, size_t cap, size_t *n, const char *line, long pid)
{
    /* adbd's groups for the shell user, without the ones above 4000 */
    static const uint32_t shell[] = { 1004, 1007, 1011, 1015, 1028, 1078, 1079, 2000,
                                      3001, 3002, 3003, 3006, 3009, 3011, 3012 };
    if (!(tawcroot_namespace.session & TAWC_NS_INIT_SESSION) || !tawc_starts_with(line, "Groups:")) return 0;
    tawc_identity id;
    const uint32_t *g = shell;
    uint32_t count = sizeof shell / sizeof shell[0];
    if (pid == tawc_getpid()) {
        tawcroot_identity_get(&id);
        g = id.groups;
        count = id.ngroups < TAWC_IDENTITY_NGROUPS ? id.ngroups : TAWC_IDENTITY_NGROUPS;
    } else {
        uint32_t u, gid;
        (void)tawcroot_namespace_peer_ids(pid, &u, &gid);
        if (u != 2000) return 0;
    }
    (void)tawc_str_append(out, cap, n, "Groups:\t");
    for (uint32_t i = 0; i < count; ++i) {
        (void)tawc_str_append_dec(out, cap, n, g[i]);
        (void)tawc_str_append(out, cap, n, " ");
    }
    return 1;
}

/* With a fake init, /proc/<pid>/stat and status show it as pid 1 and as
''')
PROTO = "static int put_ids(char *out, size_t cap, size_t *n, const char *line, long pid);\n"
edit(PROTO, PROTO + PROTO.replace("put_ids", "nb_put_groups"))
edit("!put_ids(out, cap, &n, line, pid))", "!put_ids(out, cap, &n, line, pid) &&\n"
     "                !nb_put_groups(out, cap, &n, line, pid))")
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
