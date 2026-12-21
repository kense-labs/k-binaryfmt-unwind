namespace binaryfmt_unwind;

import std;
import .internal.binaryfmt_unwind_core;

struct UnwindStep {
    ok:      bool = false,
    rc:      i64  = 0,
    next_sp: i64  = 0,
    ra_slot: i64  = 0,
}

inline fn unwind_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unaligned stack pointer or invalid frame offset"; }
    return "unwound CFA fails monotonicity or exceeds stack top";
}

inline fn unwind_frame(sp: i64, stack_top: i64, cfa_offset: i64) -> UnwindStep {
    if !binaryfmt_unwind_core::aligned8(sp) || !binaryfmt_unwind_core::aligned8(stack_top) || cfa_offset < 0 || (cfa_offset & 7) != 0 {
        return UnwindStep { ok: false, rc: 1, .. };
    }
    let cfa = sp + cfa_offset;
    if cfa <= sp || cfa > stack_top {
        return UnwindStep { ok: false, rc: 2, .. };
    }
    return UnwindStep { ok: true, rc: 0, next_sp: cfa, ra_slot: cfa - 8 };
}
