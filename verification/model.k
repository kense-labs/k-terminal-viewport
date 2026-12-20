import std;
import terminal_viewport from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tot_i in 0..3 {
        for vh_i in 0..2 {
            for tgt_i in 0..4 {
                let tot = if tot_i == 0 { -1 } else if tot_i == 1 { 5 } else { 30 };
                let vh = if vh_i == 0 { 0 } else { 10 };
                let tgt = if tgt_i == 0 { -3 } else if tgt_i == 1 { 0 } else if tgt_i == 2 { 15 } else { 40 };
                let exp = tot >= 0 && vh > 0;
                let r = terminal_viewport::scroll_to(tot, vh, tgt);
                let mt = if tot > vh { tot - vh } else { 0 };
                let ec = if tgt < 0 { 0 } else if tgt > mt { mt } else { tgt };
                let post = if exp {
                    r.rc == 0 && r.top_line == ec && r.at_bottom == (ec == mt)
                } else {
                    r.rc == 1 && !r.at_bottom
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
