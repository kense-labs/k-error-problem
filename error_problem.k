namespace error_problem;
import std;
import .internal.error_problem_core;

struct Problem {
    status: i64  = 0,
    valid:  bool = false,
}

inline fn problem_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "status must be in 400..599"; }
    return "type_uri and title must be non-empty";
}

inline fn make_problem(status: i64, type_uri: const u8[:], title: const u8[:], detail: const u8[:], out_json: u8[>..]&, meta: Problem&) -> i64 {
    meta = Problem { .. };
    if status < 400 || status > 599 {
        return 1;
    }
    if type_uri.len == 0 || title.len == 0 {
        return 2;
    }
    out_json.append("{\"type\":");
    error_problem_core::push_json_str(type_uri, out_json);
    out_json.append(",\"title\":");
    error_problem_core::push_json_str(title, out_json);
    out_json.append(",\"status\":");
    error_problem_core::push_u64_dec(status, out_json);
    if detail.len > 0 {
        out_json.append(",\"detail\":");
        error_problem_core::push_json_str(detail, out_json);
    }
    out_json.push(125);
    meta = Problem { status: status, valid: true };
    return 0;
}
