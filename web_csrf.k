namespace web_csrf;
import std;
import .internal.web_csrf_core;

struct CsrfResult {
    ok:          bool = false,
    rc:          i64  = 0,
    safe_bypass: bool = false,
}

inline fn csrf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "cross_origin_rejected"; }
    if rc == 2 { return "missing_or_short_csrf_token"; }
    if rc == 3 { return "csrf_token_mismatch"; }
    if rc == 4 { return "csrf_token_expired"; }
    return "unknown_csrf_error";
}

inline fn verify_form(
    method:          const u8[:],
    expected_origin: const u8[:],
    req_origin:      const u8[:],
    cookie_tok:      const u8[:],
    form_tok:        const u8[:],
    now_sec:         i64,
    exp_sec:         i64,
) -> CsrfResult {
    if web_csrf_core::is_safe_method(method) {
        return CsrfResult { ok: true, rc: 0, safe_bypass: true };
    }
    if req_origin.len == 0 || req_origin != expected_origin {
        return CsrfResult { ok: false, rc: 1, safe_bypass: false };
    }
    if cookie_tok.len < 8 || form_tok.len < 8 {
        return CsrfResult { ok: false, rc: 2, safe_bypass: false };
    }
    if !web_csrf_core::ct_eq(cookie_tok, form_tok) {
        return CsrfResult { ok: false, rc: 3, safe_bypass: false };
    }
    if now_sec >= exp_sec {
        return CsrfResult { ok: false, rc: 4, safe_bypass: false };
    }
    return CsrfResult { ok: true, rc: 0, safe_bypass: false };
}
