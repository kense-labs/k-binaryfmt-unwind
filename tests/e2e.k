import std;
import binaryfmt_unwind from "..";

fn main() {
    let u = binaryfmt_unwind::unwind_frame(1024, 2048, 32);
    assert(u.ok && u.next_sp == 1056 && u.ra_slot == 1048);

    let zero = binaryfmt_unwind::unwind_frame(1024, 2048, 0);
    assert(!zero.ok && zero.rc == 2);
    assert(binaryfmt_unwind::unwind_diagnostic(zero.rc) == "unwound CFA fails monotonicity or exceeds stack top");
    let e1 = binaryfmt_unwind::unwind_frame(1025, 2048, 32);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
