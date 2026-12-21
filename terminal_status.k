namespace terminal_status;

import std;
import .internal.terminal_status_core;

struct StatusLayout {
    ok:        bool = false,
    rc:        i64  = 0,
    left_len:  i64  = 0,
    right_len: i64  = 0,
    pad_len:   i64  = 0,
}

inline fn status_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_status_width"; }
    return "unknown_error";
}

inline fn update_status(term_w: i64, left: const u8[:], right: const u8[:]) -> StatusLayout {
    if term_w <= 0 {
        return StatusLayout { ok: false, rc: 1, .. };
    }
    let right_used = terminal_status_core::min_i64(right.len, term_w);
    let rem = term_w - right_used;
    let left_used = terminal_status_core::min_i64(left.len, rem);
    let pad_w = term_w - left_used - right_used;
    return StatusLayout { ok: true, rc: 0, left_len: left_used, right_len: right_used, pad_len: pad_w };
}
