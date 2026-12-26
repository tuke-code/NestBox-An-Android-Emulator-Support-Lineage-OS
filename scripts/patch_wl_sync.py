"""NestBox patch for Wayondroid's Wayland server (a45f80b, GPL-3.0): no endless start.

Waydroid's hwcomposer reads its connection from two threads. When the second one takes the answer to
a wl_display.sync the first is waiting for, the first sleeps until any other event comes, and before
the first window there is none: Android never finished starting. A client that goes quiet after a
sync now gets up to three xdg_wm_base pings, which wake it.

Usage: python3 scripts/patch_wl_sync.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

path = os.path.join(sys.argv[1], "display/wayland/wl_server.cpp")
s = open(path, encoding="utf-8").read()
if "nb_nudge" in s:
    raise SystemExit("already patched: " + path)


def edit(old, new):
    global s
    if s.count(old) != 1:
        raise SystemExit("%s: expected one match for:\n%s" % (path, old))
    s = s.replace(old, new, 1)


edit("    // The mapped toplevel's surface id, 0 if none\n", """    // NestBox: a sync was answered; any other request but a pong ends the watch
    void nb_watch() { nudges_ = 3; synced_ms_ = now_ms(); }
    void nb_heard() { nudges_ = 0; }
    // Pings a client that stayed quiet; true while it is watched
    bool nb_nudge(uint32_t now);

    // The mapped toplevel's surface id, 0 if none
""")
edit("    std::vector<uint32_t> dead_;\n    bool broken_ = false;\n",
     "    std::vector<uint32_t> dead_;\n    int nudges_ = 0;\n    uint32_t synced_ms_ = 0;\n    bool broken_ = false;\n")
edit("struct DisplayObj : Object {\n", """bool Client::nb_nudge(uint32_t now) {
    constexpr uint32_t after_ms[] = {1000, 200, 40}; // by nudges left
    if (nudges_ == 0) return false;
    if (now - synced_ms_ < after_ms[nudges_ - 1]) return true;
    --nudges_;
    for (const auto& [oid, obj] : objects_) {
        if (!dynamic_cast<const WmBase*>(obj.get())) continue;
        event(oid, 0).u32(next_serial());
        break;
    }
    return nudges_ > 0;
}

struct DisplayObj : Object {
""")
edit("if (Callback* c = client->add<Callback>(nid, 1)) c->done(client->next_serial());",
     "if (Callback* c = client->add<Callback>(nid, 1)) c->done(client->next_serial());\n            client->nb_watch();")
edit("        for (auto& c : clients_) holding |= c->release_held(now);\n",
     "        bool watching = false;\n"
     "        for (auto& c : clients_) {\n"
     "            holding |= c->release_held(now);\n"
     "            watching |= c->nb_nudge(now);\n"
     "        }\n")
edit("holding ? kHoldPollMs : -1)", "holding ? kHoldPollMs : watching ? 20 : -1)")
i = s.index("void Client::dispatch(")
j = s.index("->request(", i)
j = s.rindex("\n", i, j) + 1
s = s[:j] + "    if (opcode != 3 || !get<WmBase>(id)) nb_heard();\n" + s[j:]
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
