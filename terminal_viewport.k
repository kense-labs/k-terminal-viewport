namespace terminal_viewport;

import std;
import .internal.terminal_viewport_core;

struct ViewportResult {
    ok:        bool = false,
    rc:        i64  = 0,
    top_line:  i64  = 0,
    at_bottom: bool = false,
}

inline fn viewport_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_viewport_height"; }
    return "unknown_error";
}

inline fn scroll_to(total_lines: i64, view_h: i64, target_line: i64) -> ViewportResult {
    if total_lines < 0 || view_h <= 0 {
        return ViewportResult { ok: false, rc: 1, .. };
    }
    let max_top = if total_lines > view_h { total_lines - view_h } else { 0 };
    let clamped = terminal_viewport_core::clamp_i64(target_line, 0, max_top);
    return ViewportResult { ok: true, rc: 0, top_line: clamped, at_bottom: clamped == max_top };
}
