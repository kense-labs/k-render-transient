namespace render_transient_core;

import std;

inline fn is_pow2(n: i64) -> bool {
    return n > 0 && (n & (n - 1)) == 0;
}

inline fn align_up(v: i64, a: i64) -> i64 {
    return ((v + a - 1) / a) * a;
}
