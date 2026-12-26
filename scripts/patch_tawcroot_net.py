"""NestBox patch for Wayondroid's tawcroot (a45f80b): a machine's own MAC address.

The emulated eth0 had the same address in every machine. It now comes from <store>/net.mac
(written by the helper from the machine's settings, scripts/patch_helper_net.py) if that exists.

Usage: python3 scripts/patch_tawcroot_net.py <wayondroid-source>/tawcroot
"""
import os
import sys

path = os.path.join(sys.argv[1], "src/netemu.c")
s = open(path, encoding="utf-8").read()
if "nb_own_mac" in s:
    raise SystemExit("already patched: " + path)


def edit(old, new):
    global s
    if s.count(old) != 1:
        raise SystemExit("%s: expected one match for:\n%s" % (path, old))
    s = s.replace(old, new, 1)


edit("long tawcroot_netemu_setup(void)\n{\n", '''/* "xx:xx:xx:xx:xx:xx" from <store>/net.mac; 0 when there is none */
static int nb_own_mac(uint8_t mac[6], char text[18])
{
	TAWCROOT_PATH_SCRATCH_AUTO(scratch);
	char *path = scratch->buf[0];
	if (store_file(path, "/net.mac") < 0) return 0;
	long fd = tawc_openat(AT_FDCWD, path, O_RDONLY | O_CLOEXEC | O_NOFOLLOW, 0);
	if (fd < 0) return 0;
	long n = TAWC_RAW(TAWC_SYS_read, fd, (long)text, 17, 0, 0, 0);
	tawc_close((int)fd);
	if (n != 17) return 0;
	text[17] = 0;
	memset(mac, 0, 6);
	for (int i = 0; i < 17; ++i) {
		char c = text[i];
		if (i % 3 == 2) {
			if (c != ':') return 0;
			continue;
		}
		int v = c >= '0' && c <= '9' ? c - '0' : c >= 'a' && c <= 'f' ? c - 'a' + 10 : -1;
		if (v < 0) return 0;
		mac[i / 3] = (uint8_t)(mac[i / 3] << 4 | v);
	}
	return 1;
}

long tawcroot_netemu_setup(void)
{
''')
at = s.index("long tawcroot_netemu_setup(void)")
head, s = s[:at], s[at:]
edit('''	long e = state_open(&m, 1);
	if (e < 0) return e;
''', '''	long e = state_open(&m, 1);
	if (e < 0) return e;
	uint8_t mac[6];
	char mac_text[18];
	const int own_mac = nb_own_mac(mac, mac_text);
	if (own_mac) memcpy(m.s->link[1].mac, mac, 6);
''')
edit('''	e = populate((int)dir);
''', '''	e = populate((int)dir);
	if (e >= 0 && own_mac) e = put_in_dir((int)dir, "sys/eth0", "address", mac_text);
''')
s = head + s
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
