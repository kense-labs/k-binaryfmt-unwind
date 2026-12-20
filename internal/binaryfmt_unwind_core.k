namespace binaryfmt_unwind_core;

import std;

fn aligned8(v: i64) -> bool {
    return v > 0 && (v % 8) == 0;
}
