import std;
import error_problem from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let statuses: i64[8] = [200, 399, 400, 404, 500, 598, 599, 600];
    for si in 8 {
        for has_title in 0..2 {
            let st = statuses[si];
            let title: const u8[:] = if has_title == 1 { "Err" } else { "" };
            let want = st >= 400 && st <= 599 && has_title == 1;
            var js: u8[>..] = [];
            var meta = error_problem::Problem { .. };
            let rc = error_problem::make_problem(st, "about:blank", title, "", js, meta);
            var ok = true;
            if want {
                if rc != 0 || !meta.valid || meta.status != st || js.len < 2 || js[0] != 123 || js[js.len - 1] != 125 { ok = false; }
            } else {
                if rc == 0 || meta.valid || js.len != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    var jsi: u8[>..] = [];
    var mi = error_problem::Problem { .. };
    let rci = error_problem::make_problem_with_instance(503, "about:blank", error_problem::default_title(503), "busy", "/api/v1", jsi, mi);
    let ok_i = mi.valid && error_problem::is_server_error(503) && !error_problem::is_client_error(503) && error_problem::content_type() == "application/problem+json" && jsi.len > 20;
    law(k, true, rci == 0, ok_i);
}
