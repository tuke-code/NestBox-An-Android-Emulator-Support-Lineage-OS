// NestBox: About phone without the ROM's own rows (LineageOS version, LineageOS legal, build date,
// vendor patch level), as on the Pixel a machine presents itself as.
//
// Each row's controller class in the Settings app's compiled screens is replaced by one of
// Settings' own that is unavailable here, so the row is left out. A system app's signature block is
// read but its files are not checked against it, and no code changes, so the app stays valid. The
// shorter XML is packed again into its old place; where it would not fit the row stays.
// scripts/patch_helper_settings.py copies this file into the helper.
#pragma once

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <fcntl.h>
#include <string>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>
#include <zlib.h>

namespace nb {

inline uint32_t u16(const uint8_t* p) { return p[0] | p[1] << 8; }
inline uint32_t u32(const uint8_t* p) { return u16(p) | u16(p + 2) << 16; }
inline void put32(uint8_t* p, uint32_t v) { for (int i = 0; i < 4; ++i) p[i] = (uint8_t)(v >> 8 * i); }

inline bool read_at(int fd, uint64_t off, std::vector<uint8_t>& b, size_t n) {
    b.resize(n);
    return pread(fd, b.data(), n, (off_t)off) == (ssize_t)n;
}

// A UTF-8 string pool entry: its length in characters and in bytes, the text, a zero
inline bool swap_string(std::vector<uint8_t>& xml, const std::string& from, const std::string& to) {
    if (from.size() > 127 || to.size() > from.size()) return false;
    std::string old = std::string(2, (char)from.size()) + from + '\0';
    std::string now = std::string(2, (char)to.size()) + to;
    now.resize(old.size(), '\0');
    for (size_t i = 0; i + old.size() <= xml.size(); ++i) {
        if (memcmp(&xml[i], old.data(), old.size()) != 0) continue;
        memcpy(&xml[i], now.data(), now.size());
        return true;
    }
    return false;
}

inline bool inflate_raw(const std::vector<uint8_t>& in, std::vector<uint8_t>& out) {
    z_stream z{};
    if (inflateInit2(&z, -15) != Z_OK) return false;
    z.next_in = const_cast<Bytef*>(in.data()); z.avail_in = (uInt)in.size();
    z.next_out = out.data(); z.avail_out = (uInt)out.size();
    const int r = inflate(&z, Z_FINISH);
    inflateEnd(&z);
    return r == Z_STREAM_END && z.avail_out == 0;
}

inline std::vector<uint8_t> deflate_raw(const std::vector<uint8_t>& in) {
    z_stream z{};
    if (deflateInit2(&z, 9, Z_DEFLATED, -15, 9, Z_DEFAULT_STRATEGY) != Z_OK) return {};
    std::vector<uint8_t> out(deflateBound(&z, (uLong)in.size()));
    z.next_in = const_cast<Bytef*>(in.data()); z.avail_in = (uInt)in.size();
    z.next_out = out.data(); z.avail_out = (uInt)out.size();
    const int r = deflate(&z, Z_FINISH);
    out.resize(r == Z_STREAM_END ? out.size() - z.avail_out : 0);
    deflateEnd(&z);
    return out;
}

// Removes the element that has the attribute value [key], with its children (Android 10's "LineageOS
// legal" is a plain link without a controller). The parts of a compiled XML file follow each other,
// so the rest moves up.
inline bool drop_element(std::vector<uint8_t>& xml, const std::string& key) {
    const std::string entry = std::string(2, (char)key.size()) + key + '\0';
    if (xml.size() < 36 || u16(&xml[0]) != 3 || u32(&xml[4]) != xml.size() || u16(&xml[8]) != 1 || !(u32(&xml[24]) & 0x100)) return false;
    const uint32_t count = u32(&xml[16]), text = 8 + u32(&xml[28]);
    uint32_t index = count;
    for (uint32_t i = 0; i < count && 36 + 4 * i + 4 <= xml.size(); ++i) {
        const uint64_t at = (uint64_t)text + u32(&xml[36 + 4 * i]);
        if (at + entry.size() <= xml.size() && memcmp(&xml[at], entry.data(), entry.size()) == 0) { index = i; break; }
    }
    if (index == count) return false;
    size_t from = 0;
    int depth = 0;
    for (size_t p = 8; p + 16 <= xml.size();) {
        const uint32_t type = u16(&xml[p]), size = u32(&xml[p + 4]);
        if (size < 8 || p + size > xml.size()) return false;
        if (type == 0x102) {
            if (depth) ++depth;
            else if (size >= 36) {
                const uint32_t n = u16(&xml[p + 28]);
                for (uint32_t i = 0; i < n && 36 + 20 * i + 20 <= size; ++i)
                    if (u32(&xml[p + 36 + 20 * i + 8]) == index) { from = p; depth = 1; }
            }
        } else if (type == 0x103 && depth && --depth == 0) {
            xml.erase(xml.begin() + (long)from, xml.begin() + (long)(p + size));
            put32(&xml[4], (uint32_t)xml.size());
            return true;
        }
        p += size;
    }
    return false;
}

// Returns how many screens were changed (0 when there is nothing left to change)
inline int hide_rom_rows(const std::string& apk) {
    const int fd = open(apk.c_str(), O_RDWR | O_CLOEXEC);
    if (fd < 0) return 0;
    int changed = 0;
    struct stat st{};
    std::vector<uint8_t> tail, dir;
    const size_t want = 22 + 65535;
    if (fstat(fd, &st) == 0 && st.st_size > 22 &&
        read_at(fd, (uint64_t)st.st_size - std::min<uint64_t>(want, (uint64_t)st.st_size), tail, std::min<uint64_t>(want, (uint64_t)st.st_size))) {
        size_t e = tail.size() - 22;
        while (e > 0 && u32(&tail[e]) != 0x06054b50) --e;
        const uint32_t dir_size = u32(&tail[e + 12]), dir_at = u32(&tail[e + 16]);
        if (u32(&tail[e]) == 0x06054b50 && (uint64_t)dir_at + dir_size <= (uint64_t)st.st_size && read_at(fd, dir_at, dir, dir_size)) {
            const std::string pkg = "com.android.settings.deviceinfo.";
            const char* rows[] = {"firmwareversion.LineageVersionDetailPreferenceController", "firmwareversion.LineageApiVersionPreferenceController",
                                  "firmwareversion.LineageBuildDatePreferenceController",
                                  "firmwareversion.LineageVendorSecurityPatchLevelPreferenceController", "legal.LineageLicensePreferenceController"};
            for (size_t p = 0; p + 46 <= dir.size() && u32(&dir[p]) == 0x02014b50;) {
                const uint32_t name_len = u16(&dir[p + 28]), size = u32(&dir[p + 20]), full = u32(&dir[p + 24]), at = u32(&dir[p + 42]);
                const size_t entry = p;
                p += 46 + name_len + u16(&dir[p + 30]) + u16(&dir[p + 32]);
                if (p > dir.size()) break;
                const std::string name((const char*)&dir[entry + 46], name_len);
                if (name != "res/xml/my_device_info.xml" && name != "res/xml/firmware_version.xml" && name != "res/xml/about_legal.xml") continue;
                std::vector<uint8_t> head, packed, xml(full);
                if (u16(&dir[entry + 10]) != 8 || full > (1u << 20) || size > (1u << 20) || !read_at(fd, at, head, 30) || u32(&head[0]) != 0x04034b50) continue;
                const uint64_t data = (uint64_t)at + 30 + u16(&head[26]) + u16(&head[28]);
                if (!read_at(fd, data, packed, size) || !inflate_raw(packed, xml)) continue;
                bool hit = false;
                for (const std::string r : rows) {
                    // On the legal page the copyright row's: nothing answers its intent
                    hit |= swap_string(xml, pkg + r, pkg + (r[0] == 'l' ? "legal.Copyright" : "BrandedAccount") + "PreferenceController");
                }
                if (name == "res/xml/about_legal.xml") hit |= drop_element(xml, "lineagelicense");
                if (!hit) continue;
                std::vector<uint8_t> now = deflate_raw(xml);
                if (now.empty() || now.size() > size) continue;
                const uint32_t crc = (uint32_t)crc32(crc32(0, nullptr, 0), xml.data(), (uInt)xml.size()), now_size = (uint32_t)now.size();
                if (u16(&head[6]) & 8) { // a data descriptor follows the data
                    uint8_t d[16];
                    put32(d, 0x08074b50); put32(d + 4, crc); put32(d + 8, now_size); put32(d + 12, (uint32_t)xml.size());
                    now.insert(now.end(), d, d + 16);
                }
                now.resize(std::max<size_t>(now.size(), size), 0);
                uint8_t sums[12];
                put32(sums, crc); put32(sums + 4, now_size); put32(sums + 8, (uint32_t)xml.size());
                if (pwrite(fd, now.data(), now.size(), (off_t)data) != (ssize_t)now.size()) continue;
                if (!(u16(&head[6]) & 8) && pwrite(fd, sums, 12, (off_t)at + 14) != 12) continue;
                if (pwrite(fd, sums, 12, (off_t)dir_at + (off_t)entry + 16) == 12) ++changed;
            }
        }
    }
    close(fd);
    return changed;
}

} // namespace nb
