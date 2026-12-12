import std;
import identity_oauth from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { let text = str("{\"access_token\":\"test\",\"token_type\":\"Bearer\",\"expires_in\":", i / 16, "}");
        var out: u8[>..] = []; let ok = identity_oauth::accept_token(text, i % 16, out); law(i, i / 16 > i % 16, ok, if ok { out[..] == "test" } else { out.len == 0 }); }
}
