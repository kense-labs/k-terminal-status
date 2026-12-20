import std;
import terminal_status from "..";

fn main() {
    let r = terminal_status::update_status(20, "NORMAL", "Ln 1");
    assert(r.ok && r.left_len == 6 && r.right_len == 4 && r.pad_len == 10);

    let e = terminal_status::update_status(0, "a", "b");
    assert(!e.ok && e.rc == 1);
    assert(terminal_status::status_diagnostic(e.rc) == "invalid_status_width");

    let tight = terminal_status::update_status(6, "abcdef", "1234");
    assert(tight.ok && tight.right_len == 4 && tight.left_len == 2 && tight.pad_len == 0);
    assert(terminal_status::status_diagnostic(0) == "ok");
    assert(terminal_status::status_diagnostic(1) == "invalid_status_width");
    assert(terminal_status::status_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
