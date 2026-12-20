namespace error_problem_core;
import std;

fn push_u64_dec(val: i64, out: u8[>..]&) {
    var tmp: u8[24] = [0; 24];
    var n:   i64    = 0;
    var v = val;
    if v == 0 { out.push(48); return; }
    while v > 0 {
        tmp[n] = (48 + (v % 10)) as u8;
        v /= 10;
        n += 1;
    }
    for i in n {
        out.push(tmp[n - 1 - i]);
    }
}

fn push_json_str(s: const u8[:], out: u8[>..]&) {
    out.push(34);
    for i in s.len {
        let b = s[i];
        if b == 34 || b == 92 {
            out.push(92);
            out.push(b);
        } else if b >= 32 && b <= 126 {
            out.push(b);
        } else {
            out.push(32);
        }
    }
    out.push(34);
}
