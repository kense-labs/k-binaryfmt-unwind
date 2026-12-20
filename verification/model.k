import std;
import binaryfmt_unwind from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sps = [0, 1020, 1024];
    let offs = [-8, 0, 4, 16, 64, 128];
    for si in 0..3 {
        let sp = sps[si];
        for oi in 0..6 {
            let off = offs[oi];
            let exp = sp > 0 && sp % 8 == 0 && off > 0 && off % 8 == 0 && sp + off <= 1088;
            let r = binaryfmt_unwind::unwind_frame(sp, 1088, off);
            let post = if exp { r.rc == 0 && r.next_sp == sp + off && r.ra_slot == sp + off - 8 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
