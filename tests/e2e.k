import std;
import render_transient from "..";

fn main() {
    var p = render_transient::TransientPool { capacity: 128, cursor: 5, alloc_count: 0 };
    let r = render_transient::reserve_transient(p, 32, 16);
    assert(r.ok && r.offset == 16 && p.cursor == 48 && p.alloc_count == 1);

    let e = render_transient::reserve_transient(p, 100, 16);
    assert(!e.ok && e.rc == 2 && p.cursor == 48);
    assert(render_transient::transient_diagnostic(e.rc) == "transient_pool_exhausted");
    print("E2E OK");
}
