"""NestBox patch for Wayondroid's helper (a45f80b): a machine's own MAC and local IP address.

<instance>/nestbox.net holds "mac=xx:xx:xx:xx:xx:xx" and "ip=a.b.c.d" (each optional), written by
NestBox before every start. The address is what the guest's eth0 shows, with .1 as its gateway;
traffic leaves through the phone's own connection either way.

Usage: python3 scripts/patch_helper_net.py <wayondroid-source>/app/src/main/cpp
"""
import os
import sys

path = os.path.join(sys.argv[1], "rootless/rootless_prep.cpp")
s = open(path, encoding="utf-8").read()
if "nestbox.net" in s:
    raise SystemExit("already patched: " + path)


def edit(old, new):
    global s
    if s.count(old) != 1:
        raise SystemExit("%s: expected one match for:\n%s" % (path, old))
    s = s.replace(old, new, 1)


edit("std::string ethernet_ipconfig() {\n", '''std::string ethernet_ipconfig(const std::string& own_ip) {
    const std::string ip = own_ip.empty() ? "10.0.2.15" : own_ip;
    const std::string gateway = own_ip.empty() ? "10.0.2.2" : own_ip.substr(0, own_ip.rfind('.')) + ".1";
''')
edit('    put_utf(out, "10.0.2.15");\n', "    put_utf(out, ip);\n")
edit('    put_utf(out, "10.0.2.2");\n', "    put_utf(out, gateway);\n")
edit("    // Read from the tethering apex's dir, migrated from the legacy one\n", '''    // NestBox: the machine's own addresses
    std::string own_ip, own_mac;
    {
        const std::string net = "\\n" + read_file(l.instance + "/nestbox.net").value_or("");
        const auto value = [&net](const std::string& key) {
            const size_t at = net.find("\\n" + key + "=");
            if (at == std::string::npos) return std::string();
            const size_t from = at + key.size() + 2;
            return net.substr(from, net.find('\\n', from) - from);
        };
        own_ip = value("ip");
        own_mac = value("mac");
    }
    if (own_mac.empty() ? !remove_if_exists(l.store + "/net.mac", error)
                        : !write_mode(l.store + "/net.mac", own_mac, 0600, error)) return false;
    // Read from the tethering apex's dir, migrated from the legacy one
''')
edit("ethernet_ipconfig(), 0644, error)", "ethernet_ipconfig(own_ip), 0644, error)")
open(path, "w", encoding="utf-8", newline="\n").write(s)
print("patched", path)
