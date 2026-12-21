namespace error_problem_core;
import std;

inline fn _k_idx(i: i64, n: i64) -> i64 {
    return if i < 0 { 0 } else if i >= n { n - 1 } else { i };
}
inline fn push_u64_dec(val: i64, out: u8[>..]&) {
    var tmp: u8[32] = [0; 32];
    var n:   i64    = 0;
    var v = val;
    if v == 0 { out.push(48); return; }
    while v > 0 {
        tmp[(n) & 31] = (48 + (v % 10)) as u8;
        v /= 10;
        n += 1;
    }
    for i in n {
        out.push(tmp[(n - 1 - i) & 31]);
    }
}

inline fn push_json_str(s: const u8[:], out: u8[>..]&) {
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
