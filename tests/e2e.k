import std;
import terminal_viewport from "..";

fn main() {
    let r = terminal_viewport::scroll_to(50, 10, 100);
    assert(r.ok && r.top_line == 40 && r.at_bottom);

    let e = terminal_viewport::scroll_to(50, 0, 10);
    assert(!e.ok && e.rc == 1);
    assert(terminal_viewport::viewport_diagnostic(e.rc) == "invalid_viewport_height");

    let top = terminal_viewport::scroll_to(50, 10, -5);
    assert(top.ok && top.top_line == 0 && !top.at_bottom);
    assert(terminal_viewport::viewport_diagnostic(0) == "ok");
    assert(terminal_viewport::viewport_diagnostic(1) == "invalid_viewport_height");
    assert(terminal_viewport::viewport_diagnostic(99) == "unknown_error");
    let cov_mid = terminal_viewport::scroll_to(50, 10, 15);
    assert(cov_mid.ok && cov_mid.top_line == 15 && !cov_mid.at_bottom);
    print("E2E OK");
}
