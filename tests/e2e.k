import std;
import web_csrf from "..";

fn main() {
    // 01: valid POST form & safe GET bypass
    let r1 = web_csrf::verify_form("POST", "https://app.io", "https://app.io", "tok_12345678", "tok_12345678", 100, 200);
    assert(r1.ok && !r1.safe_bypass);
    let r2 = web_csrf::verify_form("GET", "https://app.io", "", "", "", 500, 200);
    assert(r2.ok && r2.safe_bypass);

    // 02: diagnostics for cross-origin, token mismatch, expired
    let e1 = web_csrf::verify_form("POST", "https://app.io", "https://evil.io", "tok_12345678", "tok_12345678", 100, 200);
    assert(!e1.ok && e1.rc == 1 && web_csrf::csrf_diagnostic(e1.rc) == "cross_origin_rejected");
    let e2 = web_csrf::verify_form("POST", "https://app.io", "https://app.io", "tok_12345678", "tok_12345679", 100, 200);
    assert(!e2.ok && e2.rc == 3 && web_csrf::csrf_diagnostic(e2.rc) == "csrf_token_mismatch");
    let e3 = web_csrf::verify_form("POST", "https://app.io", "https://app.io", "tok_12345678", "tok_12345678", 200, 200);
    assert(!e3.ok && e3.rc == 4 && web_csrf::csrf_diagnostic(e3.rc) == "csrf_token_expired");

    // 03: isolated replay
    let r3 = web_csrf::verify_form("DELETE", "https://app.io", "https://app.io", "abcdef1234", "abcdef1234", 199, 200);
    assert(r3.ok);
    // diagnostic coverage
    assert(web_csrf::csrf_diagnostic(0) == "ok");
    assert(web_csrf::csrf_diagnostic(1) == "cross_origin_rejected");
    assert(web_csrf::csrf_diagnostic(2) == "missing_or_short_csrf_token");
    assert(web_csrf::csrf_diagnostic(3) == "csrf_token_mismatch");
    assert(web_csrf::csrf_diagnostic(4) == "csrf_token_expired");
    assert(web_csrf::csrf_diagnostic(99) == "unknown_csrf_error");
    assert(web_csrf::csrf_diagnostic(-1) == "unknown_csrf_error");
    // edge coverage
    let e4 = web_csrf::verify_form("POST", "https://app.io", "https://app.io", "short", "short", 100, 200);
    assert(!e4.ok && e4.rc == 2 && web_csrf::csrf_diagnostic(e4.rc) == "missing_or_short_csrf_token");
    print("E2E OK");
}
