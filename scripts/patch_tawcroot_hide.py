"""NestBox patch for Wayondroid's tawcroot (a45f80b): only allowed apps see root.

NestBox's root manager (scripts/guest_root) keeps its answers in files/su/policy/<user ID>. For every
app without an "allow" there, su, nb-runas and the manager's own files do not exist, by path or in a
folder listing. The file files/su/shown switches this off; the manager itself, the
home screen and system UI (which draw its icon) always see them.
Looked up once per process, at its first path after its user changed, so it takes effect when the
app next starts.

Usage: python3 scripts/patch_tawcroot_hide.py <wayondroid-source>/tawcroot
"""
import os
import sys

ROOT = sys.argv[1]


def patch(name, edits):
    path = os.path.join(ROOT, name)
    s = open(path, encoding="utf-8").read()
    if "nb_hide" in s:
        raise SystemExit("already patched: " + path)
    for old, new in edits:
        if s.count(old) != 1:
            raise SystemExit("%s: expected one match for:\n%s" % (path, old))
        s = s.replace(old, new, 1)
    open(path, "w", encoding="utf-8", newline="\n").write(s)
    print("patched", path)


patch("include/path.h", [("#pragma once\n", """#pragma once

/* NestBox: 1 when root is hidden from this process; -1 in the state means not looked up yet */
extern int nb_hide_state;
int nb_hide_root(void);
""")])

patch("src/identity.c", [
    ('#include "namespace.h"\n', '#include "namespace.h"\n#include "path.h"\n'),
    ("	__atomic_store_n(&g_ident_seq, s + 2, __ATOMIC_RELEASE);\n", """	__atomic_store_n(&nb_hide_state, next->euid >= 10000 ? -1 : 0, __ATOMIC_RELAXED);
	__atomic_store_n(&g_ident_seq, s + 2, __ATOMIC_RELEASE);
"""),
])

patch("src/path.c", [
    ("static tawcroot_path_result path_translate(const char *guest_path,\n", """extern uint32_t tawcroot_identity_euid(void);
extern void tawcroot_owners_stat(struct stat *st);
int nb_hide_state;

int nb_hide_root(void)
{
	int v = __atomic_load_n(&nb_hide_state, __ATOMIC_RELAXED);
	if (v >= 0) return v;
	/* Settled first: the lookup below translates a path itself */
	__atomic_store_n(&nb_hide_state, 0, __ATOMIC_RELAXED);
	const uint32_t uid = tawcroot_identity_euid();
	if (uid < 10000) return 0;
	TAWCROOT_PATH_SCRATCH_AUTO(scratch);
	char *at = scratch->buf[0];
	/* The home screen and system UI draw the manager's icon; the manager comes last, its path is used below */
	static const char *const seers[] = {
		"/data/user_de/0/com.android.launcher3", "/data/user_de/0/com.android.systemui", "/data/data/app.nestbox.root",
	};
	tawcroot_path_result r;
	struct stat st;
	for (int i = 0; i < 3; ++i) {
		r = tawcroot_path_translate(seers[i], at, TAWCROOT_PATH_SCRATCH_SIZE, TAWCROOT_PATH_FOLLOW,
			TAWCROOT_PATH_INTENT_READ);
		if (r.err || TAWC_RAW(TAWC_SYS_fstatat, r.base_fd, (long)at, (long)&st, 0, 0, 0)) {
			if (i == 2) return 0; /* Without the manager root is off */
			continue;
		}
		tawcroot_owners_stat(&st);
		if (st.st_uid == uid) return 0;
	}
	size_t end = tawc_strlen(at), n = end;
	if (tawc_str_append(at, TAWCROOT_PATH_SCRATCH_SIZE, &n, "/files/su/shown") == 0 &&
	    TAWC_RAW(TAWC_SYS_faccessat, r.base_fd, (long)at, 0, 0, 0, 0) == 0) return 0;
	char id[] = "00000";
	uint32_t app = uid % 100000;
	for (size_t i = sizeof id - 2; app; app /= 10) id[i--] = (char)('0' + app % 10);
	at[n = end] = 0;
	if (tawc_str_append(at, TAWCROOT_PATH_SCRATCH_SIZE, &n, "/files/su/policy/") == 0 &&
	    tawc_str_append(at, TAWCROOT_PATH_SCRATCH_SIZE, &n, id) == 0) {
		long fd = tawc_openat(r.base_fd, at, O_RDONLY | O_CLOEXEC, 0);
		if (fd >= 0) {
			char c = 0;
			TAWC_RAW(TAWC_SYS_read, fd, (long)&c, 1, 0, 0, 0);
			tawc_close((int)fd);
			if (c == 'a') return 0; /* "allow" */
		}
	}
	__atomic_store_n(&nb_hide_state, 1, __ATOMIC_RELAXED);
	return 1;
}

/* A finished route (relative to its base) that belongs to root */
static int nb_is_root_path(const char *suffix)
{
	static const char *const paths[] = {
		"system/xbin/su", "system/bin/nb-runas", "dev/busybox", "busybox",
		"system/product/app/NestBoxRoot", "product/app/NestBoxRoot",
		/* below the /data bind, and where Android mounts /data/data again */
		"app.nestbox.root", "data/app.nestbox.root", "user/0/app.nestbox.root", "user_de/0/app.nestbox.root",
	};
	for (size_t i = 0; i < sizeof paths / sizeof *paths; ++i) {
		const char *a = paths[i], *b = suffix;
		while (*a && *a == *b) { ++a; ++b; }
		if (!*a && (!*b || *b == '/')) return 1;
	}
	return 0;
}

static tawcroot_path_result path_translate(const char *guest_path,
"""),
    ("	tawcroot_mounts_sync();\n\n	/* No lazy-reopen needed", "	tawcroot_mounts_sync();\n	const int hide = nb_hide_root();\n\n	/* No lazy-reopen needed"),
    ("	if (r.err == 0) tawcroot_rescue_note(r.base_fd, out_suffix);\n", """	if (r.err == 0 && hide && nb_is_root_path(out_suffix)) r.err = TAWC_ENOENT;
	if (r.err == 0) tawcroot_rescue_note(r.base_fd, out_suffix);
"""),
])

patch("src/syscalls_fd.c", [
    ("static long handle_getdents64(const tawcroot_syscall_args *args,\n", """/* Drops su from a listing of /system/xbin (or nb-runas, NestBoxRoot from theirs) */
static long nb_hide_entries(int fd, char *buf, long n)
{
	static const char *const names[] = { "su", "nb-runas", "NestBoxRoot", "app.nestbox.root" };
	static const char *const dirs[] = { "/system/xbin", "/system/bin", "/product/app", "" };
	char self[32];
	char *link = 0;
	TAWCROOT_PATH_SCRATCH_AUTO(scratch);
	long ln = 0, out = 0;
	for (long in = 0; in + 19 < n; ) {
		unsigned reclen = *(unsigned short *)(buf + in + 16);
		if (reclen < 20 || in + (long)reclen > n) break;
		int drop = 0;
		for (int i = 0; i < 4 && !drop; ++i) {
			if (!tawc_streq(buf + in + 19, names[i])) continue;
			if (!link) {
				link = scratch->buf[0];
				ln = tawc_proc_fd_path(self, sizeof self, fd, 0) < 0 ? 0 :
					tawc_readlinkat(AT_FDCWD, self, link, TAWCROOT_PATH_SCRATCH_SIZE - 1);
				if (ln < 0) ln = 0;
				link[ln] = 0;
			}
			long dl = (long)tawc_strlen(dirs[i]);
			drop = ln >= dl && tawc_streq(link + ln - dl, dirs[i]);
		}
		if (!drop) {
			if (out != in) memmove(buf + out, buf + in, reclen);
			out += reclen;
		}
		in += reclen;
	}
	return out;
}

static long nb_getdents(int fd, void *buf, unsigned count)
{
	for (;;) {
		long n = TAWC_RAW(TAWC_SYS_getdents64, fd, (long)buf, (long)count, 0, 0, 0);
		if (n <= 0 || !nb_hide_root()) return n;
		n = nb_hide_entries(fd, buf, n);
		if (n > 0) return n; /* else only hidden names in this batch */
	}
}

static long handle_getdents64(const tawcroot_syscall_args *args,
"""),
    ("""	long n = TAWC_RAW(TAWC_SYS_getdents64, fd, (long)buf,
	                  (long)count, 0, 0, 0);
	if (n <= 0 || (tawcroot""", """	long n = nb_getdents(fd, buf, count);
	if (n <= 0 || (tawcroot"""),
])
