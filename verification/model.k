import std;
import render_transient from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let szs: i64[3] = [0, 64, 140];
    let als: i64[2] = [3, 16];
    for si in 0..3 {
        for ai in 0..2 {
            for cur in 0..2 {
                let sz = szs[si];
                let al = als[ai];
                let c0 = cur * 8;
                var p = render_transient::TransientPool { capacity: 128, cursor: c0, alloc_count: 0 };
                let res = render_transient::reserve_transient(p, sz, al);
                let aligned = if al == 16 { ((c0 + 15) / 16) * 16 } else { 0 };
                let exp = (sz > 0) && (al == 16) && (aligned + sz <= 128);
                let post = if exp {
                    res.rc == 0 && res.offset == aligned && p.cursor == aligned + sz
                } else {
                    res.rc > 0 && p.cursor == c0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
