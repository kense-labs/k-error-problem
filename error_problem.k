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

inline fn is_client_error(status: i64) -> bool { return status >= 400 && status <= 499; }
inline fn is_server_error(status: i64) -> bool { return status >= 500 && status <= 599; }
inline fn content_type() -> const u8[:] { return "application/problem+json"; }

inline fn default_title(status: i64) -> const u8[:] {
    if status == 400 { return "Bad Request"; }
    if status == 401 { return "Unauthorized"; }
    if status == 403 { return "Forbidden"; }
    if status == 404 { return "Not Found"; }
    if status == 409 { return "Conflict"; }
    if status == 422 { return "Unprocessable Content"; }
    if status == 429 { return "Too Many Requests"; }
    if status == 500 { return "Internal Server Error"; }
    if status == 502 { return "Bad Gateway"; }
    if status == 503 { return "Service Unavailable"; }
    if status == 504 { return "Gateway Timeout"; }
    return "Error";
}

inline fn make_problem_with_instance(status: i64, type_uri: const u8[:], title: const u8[:], detail: const u8[:], instance: const u8[:], out_json: u8[>..]&, meta: Problem&) -> i64 {
    meta.status = 0;
    meta.valid = false;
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
    if instance.len > 0 {
        out_json.append(",\"instance\":");
        error_problem_core::push_json_str(instance, out_json);
    }
    out_json.push(125);
    meta.status = status;
    meta.valid = true;
    return 0;
}

inline fn make_problem(status: i64, type_uri: const u8[:], title: const u8[:], detail: const u8[:], out_json: u8[>..]&, meta: Problem&) -> i64 {
    return make_problem_with_instance(status, type_uri, title, detail, "", out_json, meta);
}
