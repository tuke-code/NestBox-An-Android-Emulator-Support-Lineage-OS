"""NestBox patch for Wayondroid's helper (a45f80b): guest commands no longer hold up touches.

The helper serves its requests one after another on one thread, and `exec` waited there for the
guest command to finish. Touches and keys are requests too, so while NestBox ran its commands
after a boot (or installed an app) the screen showed the guest but nothing reacted, for 10 to 20
seconds. exec, apps and launch now start the command on that thread and wait for it on another.

Usage: python3 scripts/patch_helper_exec.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

root = sys.argv[1]


def patch(rel, edits):
    path = os.path.join(root, rel)
    s = open(path, encoding="utf-8").read()
    if "nb_exec_async" in s:
        raise SystemExit("already patched: " + path)
    for old, new in edits:
        if s.count(old) != 1:
            raise SystemExit("%s: expected one match for:\n%s" % (path, old))
        s = s.replace(old, new, 1)
    open(path, "w", encoding="utf-8", newline="\n").write(s)
    print("patched", path)


patch("rootless/rootless_instance.h", [(
    "    ExecResult exec(const std::vector<std::string>& argv, int timeout_ms) const;\n",
    "    ExecResult exec(const std::vector<std::string>& argv, int timeout_ms) const;\n"
    "    // nb_exec_async: starts it now; the returned function waits for its end, on any\n"
    "    // thread and without this object. *cancel gives up early, as at the timeout.\n"
    "    std::function<ExecResult()> exec_start(const std::vector<std::string>& argv, int timeout_ms,\n"
    "                                           const std::atomic<bool>* cancel) const;\n",
), (
    "#pragma once\n", "#pragma once\n\n#include <atomic>\n#include <functional>\n",
)])

patch("rootless/rootless_instance.cpp", [(
    "ExecResult Instance::exec(const std::vector<std::string>& argv, int timeout_ms) const {\n"
    "    ExecResult r;\n",
    "ExecResult Instance::exec(const std::vector<std::string>& argv, int timeout_ms) const {\n"
    "    return exec_start(argv, timeout_ms, nullptr)();\n"
    "}\n\n"
    "// nb_exec_async\n"
    "std::function<ExecResult()> Instance::exec_start(const std::vector<std::string>& argv, int timeout_ms,\n"
    "                                                 const std::atomic<bool>* cancel) const {\n"
    "    ExecResult r;\n",
), (
    "        r.error = \"instance is not running\";\n        return r;\n",
    "        r.error = \"instance is not running\";\n        return [r] { return r; };\n",
), (
    "        r.error = std::string(\"pipe: \") + strerror(errno);\n        return r;\n",
    "        r.error = std::string(\"pipe: \") + strerror(errno);\n        return [r] { return r; };\n",
), (
    "        r.error = std::string(\"fork: \") + strerror(errno);\n        return r;\n    }\n"
    "    const int64_t deadline = monotonic_ms() + timeout_ms;\n",
    "        r.error = std::string(\"fork: \") + strerror(errno);\n        return [r] { return r; };\n    }\n"
    "    const int64_t deadline = monotonic_ms() + timeout_ms;\n"
    "    const int from = out[0];\n"
    "    return [pid, from, deadline, cancel] {\n"
    "    ExecResult r;\n",
), (
    "        if (left <= 0) {\n            r.timed_out = true;\n",
    "        if (left <= 0 || (cancel && *cancel)) {\n            r.timed_out = true;\n",
), (
    "        pollfd p{out[0], POLLIN, 0};\n        const int pr = ::poll(&p, 1, (int)std::min<int64_t>(left, 1000));\n",
    "        pollfd p{from, POLLIN, 0};\n        const int pr = ::poll(&p, 1, (int)std::min<int64_t>(left, 200));\n",
), (
    "        const ssize_t n = read(out[0], buf, sizeof buf);\n        if (n < 0 && errno == EINTR) continue;\n"
    "        if (n <= 0) break;\n        if (r.output.size()",
    "        const ssize_t n = read(from, buf, sizeof buf);\n        if (n < 0 && errno == EINTR) continue;\n"
    "        if (n <= 0) break;\n        if (r.output.size()",
), (
    "        if (pr <= 0) continue;\n",
    "        // Ended, but its output is still open: Android 13's system_server keeps what `cmd` hands\n"
    "        // it, and so do background jobs. What it wrote has been read by now.\n"
    "        siginfo_t si{};\n"
    "        if (pr == 0 && waitid(P_PID, (id_t)pid, &si, WEXITED | WNOHANG | WNOWAIT) == 0 && si.si_pid == pid) break;\n"
    "        if (pr <= 0) continue;\n",
), (
    "    close(out[0]);\n    if (r.timed_out) kill(pid, SIGKILL);\n",
    "    close(from);\n    if (r.timed_out) kill(pid, SIGKILL);\n",
), (
    "    r.exit_code = r.timed_out ? -1 : (WIFEXITED(st) ? WEXITSTATUS(st) : -1);\n    return r;\n}\n",
    "    r.exit_code = r.timed_out ? -1 : (WIFEXITED(st) ? WEXITSTATUS(st) : -1);\n    return r;\n    };\n}\n",
)])

patch("helper/line_server.h", [(
    "#include <string>\n#include <vector>\n", "#include <atomic>\n#include <mutex>\n#include <string>\n#include <vector>\n",
), (
    "    void request_quit() { quit_ = true; }\n",
    "    void request_quit() { quit_ = true; }\n"
    "    // A debug request's reply goes to its own connection, so it can't come later\n"
    "    bool in_debug() const { return in_debug_; }\n",
), (
    "    bool quit_ = false;\n",
    "    std::atomic<bool> quit_{false};\n"
    "    std::recursive_mutex out_lock_; // nb_exec_async: replies also come from other threads\n",
)])

patch("helper/line_server.cpp", [(
    "    const std::string msg = line + \"\\n\";\n    const char* p = msg.data();\n",
    "    const std::lock_guard<std::recursive_mutex> lock(out_lock_); // nb_exec_async\n"
    "    const std::string msg = line + \"\\n\";\n    const char* p = msg.data();\n",
), (
    "    const int saved = out_fd_;\n",
    "    const std::lock_guard<std::recursive_mutex> lock(out_lock_);\n    const int saved = out_fd_;\n",
)])

patch("helper/rootless_server.h", [(
    "#include <memory>\n", "#include <atomic>\n#include <functional>\n#include <memory>\n",
), (
    "    rootless::Instance* find(const std::string& instance);\n",
    "    // nb_exec_async: runs argv in the guest, then done(result) on another thread\n"
    "    void exec_async(rootless::Instance* in, const std::vector<std::string>& argv, int timeout_ms,\n"
    "                    std::function<void(const rootless::ExecResult&)> done);\n\n"
    "    rootless::Instance* find(const std::string& instance);\n",
), (
    "    RootlessOptions options_;\n",
    "    std::atomic<int> jobs_{0};\n    std::atomic<bool> quitting_{false};\n    RootlessOptions options_;\n",
)])

patch("helper/rootless_server.cpp", [(
    "#include <set>\n", "#include <set>\n#include <thread>\n",
), (
    "void RootlessServer::shutdown() {\n    for (auto& [name, in] : instances_) in->stop();\n}\n",
    "void RootlessServer::shutdown() {\n"
    "    quitting_ = true;\n"
    "    for (auto& [name, in] : instances_) in->stop();\n"
    "    // The waiting threads use this object: they notice quitting_ within 200 ms\n"
    "    while (jobs_ > 0) usleep(10000);\n"
    "}\n\n"
    "// nb_exec_async\n"
    "void RootlessServer::exec_async(Instance* in, const std::vector<std::string>& argv, int timeout_ms,\n"
    "                                std::function<void(const rootless::ExecResult&)> done) {\n"
    "    if (in_debug()) return done(in->exec(argv, timeout_ms));\n"
    "    // Started here, not on the thread: its death signal follows the thread that forks it\n"
    "    auto wait = in->exec_start(argv, timeout_ms, &quitting_);\n"
    "    ++jobs_;\n"
    "    std::thread([this, wait, done] {\n"
    "        done(wait());\n"
    "        --jobs_;\n"
    "    }).detach();\n"
    "}\n",
), (
    "    const auto r = in->exec(std::vector<std::string>(args.begin() + 2, args.end()), std::max(100, to_int(args[1], 10000)));\n"
    "    if (!r.error.empty()) return reply(id, false, r.error);\n"
    "    reply(id, true, \"exit=\" + std::to_string(r.exit_code) + \"\\n\" + r.output);\n",
    "    exec_async(in, std::vector<std::string>(args.begin() + 2, args.end()), std::max(100, to_int(args[1], 10000)),\n"
    "               [this, id](const rootless::ExecResult& r) {\n"
    "    if (!r.error.empty()) return reply(id, false, r.error);\n"
    "    reply(id, true, \"exit=\" + std::to_string(r.exit_code) + \"\\n\" + r.output);\n"
    "    });\n",
), (
    "    const auto r = in->exec({\"cmd\", \"package\", \"query-activities\", \"--brief\", \"--components\", \"-a\", \"android.intent.action.MAIN\",\n"
    "                             \"-c\", \"android.intent.category.LAUNCHER\"},\n"
    "                            30000);\n",
    "    exec_async(in, {\"cmd\", \"package\", \"query-activities\", \"--brief\", \"--components\", \"-a\", \"android.intent.action.MAIN\",\n"
    "                    \"-c\", \"android.intent.category.LAUNCHER\"},\n"
    "               30000, [this, id](const rootless::ExecResult& r) {\n",
), (
    "        if (valid_package(pkg) && seen.insert(pkg).second) out += pkg + \"\\t\" + pkg + \"\\n\";\n    }\n    reply(id, true, out);\n",
    "        if (valid_package(pkg) && seen.insert(pkg).second) out += pkg + \"\\t\" + pkg + \"\\n\";\n    }\n    reply(id, true, out);\n    });\n",
), (
    "    const auto r = in->exec({\"sh\", \"-c\", kLaunchScript, \"sh\", args[1]}, 15000);\n"
    "    if (!r.error.empty()) return reply(id, false, r.error);\n"
    "    reply(id, r.exit_code == 0, r.exit_code == 0 ? \"\" : \"could not launch \" + args[1]);\n",
    "    const std::string package = args[1];\n"
    "    exec_async(in, {\"sh\", \"-c\", kLaunchScript, \"sh\", package}, 15000, [this, id, package](const rootless::ExecResult& r) {\n"
    "    if (!r.error.empty()) return reply(id, false, r.error);\n"
    "    reply(id, r.exit_code == 0, r.exit_code == 0 ? \"\" : \"could not launch \" + package);\n"
    "    });\n",
)])
