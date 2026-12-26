#!/usr/bin/env python3
"""Lets tawcroot's binder close file arrays (BINDER_TYPE_FDA) with their message, as the kernel does.

A program closes the single files it got (BINDER_TYPE_FD) itself, but leaves arrays, which carry the
handles of graphics buffers and message queues between HIDL services, to BC_FREE_BUFFER. Nothing did
that here: mediaserver kept two files for every video frame and would have reached its limit of 32768
after some ten minutes of video.

The files of a message are listed in a private copy-on-touch table as large as the receive buffer, at
the message's own place in it. The place is the message's until it is freed, and always large enough:
the array and its object lie in it.

Usage: python3 scripts/patch_tawcroot_fda.py <tawcroot-dir>
"""
import os
import sys

path = os.path.join(sys.argv[1], "src/binder.c")
s = open(path, encoding="utf-8").read()
if "nb_fda" in s:
    raise SystemExit("already patched: " + path)

for old, new in [
    ("	uint8_t *alias;       /* our RW view of the buffer */\n};\n",
     "	uint8_t *alias;       /* our RW view of the buffer */\n"
     "	uint32_t *nb_fda;     /* per message: count, then the fds of its arrays */\n};\n"),
    ("		s->alias = alias;\n",
     "		s->alias = alias;\n"
     "		long side = tawc_mmap(0, BW_BUFFER_SIZE, PROT_READ_ | PROT_WRITE_, MAP_PRIVATE_ | MAP_ANONYMOUS_, -1, 0);\n"
     "		s->nb_fda = side < 0 && side > -4096 ? (uint32_t *)0 : (uint32_t *)side;\n"),
    ("	unreserve(s->buf_fd);\n	s->alias = 0;\n",
     "	unreserve(s->buf_fd);\n	s->alias = 0;\n"
     "	if (s->nb_fda) tawc_munmap(s->nb_fda, BW_BUFFER_SIZE);\n	s->nb_fda = 0;\n"),
    # sending: files that are also in the request must outlive the send
    ("static long round_trip(struct thread_slot *t, int nsend, int *nfds, ucontext_t *uc)\n",
     "static long round_trip(struct thread_slot *t, int nsend, uint64_t close_sent, int *nfds, ucontext_t *uc)\n"),
    ("	long rv = send_msg(t->sock, &m, (const int *)(t->stage + SCRATCH_FDS), nsend);\n",
     "	long rv = send_msg(t->sock, &m, (const int *)(t->stage + SCRATCH_FDS), nsend);\n"
     "	for (int i = 0; i < nsend; i++)\n"
     "		if (close_sent >> i & 1) tawc_close(fds[i]);\n"),
    ("	long rv = round_trip(t, 0, &nfds, 0);\n", "	long rv = round_trip(t, 0, 0, &nfds, 0);\n"),
    ("	long rv = round_trip(t, nsend, &nfds, uc);\n",
     "	long rv = round_trip(t, nsend, close_sent, &nfds, uc);\n"),
    ("static long write_read(struct binder_slot *s,",
     r"""/* The message at guest address `addr` is about to be freed: close the files of its arrays. Those
 * the same request sends on are returned as a mask of `sent`, to close once it is out. */
static uint64_t nb_fda_free(struct binder_slot *s, uint64_t addr, const int *sent, int nsent)
{
	uint64_t off = addr - s->map_base, later = 0;
	if (!s->nb_fda || !s->map_base || off > BW_BUFFER_SIZE - 4 || off % 4) return 0;
	uint32_t *list = s->nb_fda + off / 4;
	uint32_t n = *list;
	*list = 0;
	for (uint32_t i = 1; i <= n && i <= BW_MAX_FDS; i++) {
		int fd = (int)list[i], k = 0;
		list[i] = 0; /* a later message may start here, and read it as its count */
		while (k < nsent && sent[k] != fd) k++;
		if (k < nsent) later |= 1ull << k;
		else tawc_close(fd);
	}
	return later;
}

/* A message arrived: remember the files that lie past its data and offsets, in its arrays. */
static void nb_fda_note(struct binder_slot *s, const uint8_t *br, uint64_t len, const struct bw_fixup *fx, uint32_t n)
{
	if (!s->nb_fda || !n) return;
	for (uint64_t at = 0; len - at >= 4;) {
		uint32_t cmd;
		memcpy(&cmd, br + at, 4);
		uint64_t size = _IOC_SIZE(cmd);
		if (len - at - 4 < size) return;
		if (cmd == BR_TRANSACTION || cmd == BR_TRANSACTION_SEC_CTX || cmd == BR_REPLY) {
			struct binder_transaction_data tr; /* secctx: starts with the same */
			memcpy(&tr, br + at + 4, sizeof tr);
			uint64_t off = tr.data.ptr.buffer - s->map_base;
			uint64_t arrays = off + BW_ALIGN8(tr.data_size) + BW_ALIGN8(tr.offsets_size);
			if (off > BW_BUFFER_SIZE - 4 || off % 4) return;
			uint32_t *list = s->nb_fda + off / 4, count = 0;
			for (uint32_t i = 0; i < n && i < BW_MAX_FDS; i++) {
				if (fx[i].offset < arrays || fx[i].offset > BW_BUFFER_SIZE - 4) continue;
				memcpy(&list[++count], s->alias + fx[i].offset, 4);
			}
			if (count) *list = count;
			return; /* binderd puts one message into a response */
		}
		at += 4 + size;
	}
}

static long write_read(struct binder_slot *s,"""),
    ("	rq->total = pos;\n\n	drain_poll(s);\n",
     r"""	rq->total = pos;

	uint64_t close_sent = 0;
	for (uint64_t at = 0; rq->write_size - at >= 4;) {
		uint32_t cmd;
		memcpy(&cmd, bc + at, 4);
		uint64_t len = _IOC_SIZE(cmd), addr;
		if (rq->write_size - at - 4 < len) break;
		if (cmd == BC_FREE_BUFFER) {
			memcpy(&addr, bc + at + 4, 8);
			close_sent |= nb_fda_free(s, addr, (const int *)(stage + SCRATCH_FDS), nsend);
		}
		at += 4 + len;
	}

	drain_poll(s);
"""),
    ("	long status = r->status;\n	uint64_t read_len",
     "	nb_fda_note(s, br, r->read_len, fx, r->nfixups < (uint32_t)nfds ? r->nfixups : (uint32_t)nfds);\n"
     "	long status = r->status;\n	uint64_t read_len"),
]:
    if s.count(old) != 1:
        raise SystemExit("%s: expected one match for:\n%s" % (path, old))
    s = s.replace(old, new, 1)
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
