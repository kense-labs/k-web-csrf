import std;
import web_csrf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let methods = ["GET", "POST", "PUT"];
    let origins = ["https://app.io", "https://evil.io"];
    let toks = ["tok_12345678", "tok_99999999", "short"];
    let nows = [100, 200];
    for mi in 3 {
        for oi in 2 {
            for ti in 3 {
                for ni in 2 {
                    let r = web_csrf::verify_form(methods[mi], "https://app.io", origins[oi], "tok_12345678", toks[ti], nows[ni], 200);
                    let exp = (mi == 0) || (oi == 0 && ti == 0 && ni == 0);
                    let post = if exp {
                        r.rc == 0 && r.safe_bypass == (mi == 0)
                    } else {
                        r.rc != 0 && !r.safe_bypass
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
