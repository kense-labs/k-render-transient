import std;
import render_transient from "..";

fn main() {
    var p = render_transient::TransientPool { capacity: 128, cursor: 5, alloc_count: 0 };
    let r = render_transient::reserve_transient(p, 32, 16);
    assert(r.ok && r.offset == 16 && p.cursor == 48 && p.alloc_count == 1);

    let e = render_transient::reserve_transient(p, 100, 16);
    assert(!e.ok && e.rc == 2 && p.cursor == 48);
    assert(render_transient::transient_diagnostic(e.rc) == "transient_pool_exhausted");
    assert(render_transient::transient_diagnostic(0) == "ok");
    assert(render_transient::transient_diagnostic(1) == "invalid_size_or_alignment");
    assert(render_transient::transient_diagnostic(2) == "transient_pool_exhausted");
    assert(render_transient::transient_diagnostic(99) == "unknown_error");
    var cov_sp_1 = render_transient::TransientPool { capacity: 128, cursor: 5, alloc_count: 0 };
    let cov_r_1 = render_transient::reserve_transient(cov_sp_1, 0, 16);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
