import std;
import error_problem from "..";

fn main() {
    var js: u8[>..] = [];
    var p = error_problem::Problem { .. };
    // 01: valid RFC 9457 problem JSON with escaping
    assert(error_problem::make_problem(404, "https://err.k/not-found", "Not Found", "item \"x\"", js, p) == 0);
    assert(p.valid && p.status == 404);
    assert(js[..] == "{\"type\":\"https://err.k/not-found\",\"title\":\"Not Found\",\"status\":404,\"detail\":\"item \\\"x\\\"\"}");

    // 02: non-error status 200 rejected
    var bad: u8[>..] = [];
    let rc_s = error_problem::make_problem(200, "about:blank", "OK", "", bad, p);
    assert(rc_s == 1 && !p.valid && error_problem::problem_diagnostic(rc_s) == "status must be in 400..599");

    // 03: boundary status 599 accepted
    var js599: u8[>..] = [];
    assert(error_problem::make_problem(599, "about:blank", "Timeout", "", js599, p) == 0 && p.status == 599);

    // 04: empty type_uri or title diagnostic
    var bad2: u8[>..] = [];
    let rc_empty = error_problem::make_problem(400, "", "Bad Request", "", bad2, p);
    assert(rc_empty == 2 && !p.valid && error_problem::problem_diagnostic(rc_empty) == "type_uri and title must be non-empty");
    assert(error_problem::problem_diagnostic(0) == "ok");
    // 05: make_problem_with_instance, is_client_error, is_server_error, content_type, default_title
    var jsi: u8[>..] = [];
    assert(error_problem::make_problem_with_instance(409, "about:blank", error_problem::default_title(409), "dup", "/orders/1", jsi, p) == 0);
    assert(jsi[..] == "{\"type\":\"about:blank\",\"title\":\"Conflict\",\"status\":409,\"detail\":\"dup\",\"instance\":\"/orders/1\"}");
    assert(error_problem::is_client_error(409) && !error_problem::is_server_error(409));
    assert(error_problem::is_server_error(503) && !error_problem::is_client_error(503));
    assert(error_problem::content_type() == "application/problem+json" && error_problem::default_title(503) == "Service Unavailable");
    print("E2E OK");
}
