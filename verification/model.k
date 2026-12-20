import std;
import terminal_status from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tw_i in 0..4 {
        for l_i in 0..3 {
            for r_i in 0..3 {
                let tw = if tw_i == 0 { 0 } else if tw_i == 1 { 4 } else if tw_i == 2 { 10 } else { 20 };
                let ls: const u8[:] = if l_i == 0 { "" } else if l_i == 1 { "MODE" } else { "LONG_LEFT" };
                let rs: const u8[:] = if r_i == 0 { "" } else if r_i == 1 { "OK" } else { "123456" };
                let exp = tw > 0;
                let res = terminal_status::update_status(tw, ls, rs);
                let post = if exp {
                    let er = if rs.len < tw { rs.len } else { tw };
                    let el = if ls.len < (tw - er) { ls.len } else { tw - er };
                    res.rc == 0 && res.right_len == er && res.left_len == el && res.left_len + res.right_len + res.pad_len == tw
                } else {
                    res.rc == 1 && res.pad_len == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
