namespace render_transient;

import std;
import .internal.render_transient_core;

struct TransientPool {
    capacity:    i64 = 256,
    cursor:      i64 = 0,
    alloc_count: i64 = 0,
}

struct TransientSlice {
    ok:     bool = false,
    rc:     i64  = 0,
    offset: i64  = 0,
    size:   i64  = 0,
}

inline fn transient_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_size_or_alignment"; }
    if rc == 2 { return "transient_pool_exhausted"; }
    return "unknown_error";
}

inline fn reserve_transient(pool: TransientPool&, size: i64, align: i64) -> TransientSlice {
    if size <= 0 || !render_transient_core::is_pow2(align) || align > 256 {
        return TransientSlice { ok: false, rc: 1, .. };
    }
    let off = render_transient_core::align_up(pool.cursor, align);
    let end_off = off + size;
    if end_off > pool.capacity {
        return TransientSlice { ok: false, rc: 2, .. };
    }
    pool.cursor = end_off;
    pool.alloc_count += 1;
    return TransientSlice { ok: true, rc: 0, offset: off, size: size };
}
