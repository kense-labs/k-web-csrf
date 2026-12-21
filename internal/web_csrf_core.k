namespace web_csrf_core;
import std;

inline fn is_safe_method(m: const u8[:]) -> bool {
    return m == "GET" || m == "HEAD" || m == "OPTIONS";
}

// Constant-time byte slice equality
inline fn ct_eq(a: const u8[:], b: const u8[:]) -> bool {
    if a.len != b.len || a.len < 8 { return false; }
    var diff: u8 = 0;
    for i in a.len {
        diff |= a[i] ^ b[i];
    }
    return diff == 0;
}
