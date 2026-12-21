namespace binaryfmt_unwind_core;

import std;

inline fn aligned8(v: i64) -> bool {
    return v > 0 && (v & 7) == 0;
}
