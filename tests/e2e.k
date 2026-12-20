import std;
import math;
import linalg_cg from "..";

fn main() {
    let a = [4.0, 1.0, 1.0, 3.0];
    let b = [1.0, 2.0];
    let r = linalg_cg::iterate_cg(a[..], b[..], 2, 20, 1.0e-10);
    assert(r.ok && r.residual <= 1.0e-10 && abs(r.x[0] - (1.0 / 11.0)) < 1.0e-9 && abs(r.x[1] - (7.0 / 11.0)) < 1.0e-9);

    let neg = [-2.0, 0.0, 0.0, -2.0];
    let bad = linalg_cg::iterate_cg(neg[..], b[..], 2, 10, 1.0e-8);
    assert(!bad.ok && bad.rc == 3);
    assert(linalg_cg::cg_diagnostic(bad.rc) == "non-positive curvature encountered");

    let id = [2.0, 0.0, 0.0, 2.0];
    let r2 = linalg_cg::iterate_cg(id[..], b[..], 2, 5, 1.0e-10);
    assert(r2.ok && r2.iters <= 2 && abs(r2.x[1] - 1.0) < 1.0e-10);

    let bad_p = linalg_cg::iterate_cg(a[..], b[..], 0, 10, 1.0e-8);
    assert(!bad_p.ok && bad_p.rc == 1);
    assert(linalg_cg::cg_diagnostic(0) == "ok");
    assert(linalg_cg::cg_diagnostic(1) == "invalid solver parameters");
    let bad_len = linalg_cg::iterate_cg(a[..], b[..], 3, 10, 1.0e-8);
    assert(!bad_len.ok && bad_len.rc == 2);
    assert(linalg_cg::cg_diagnostic(2) == "input dimension mismatch");
    let zb = [0.0, 0.0];
    let r0 = linalg_cg::iterate_cg(a[..], zb[..], 2, 5, 1.0e-8);
    assert(r0.ok && r0.iters == 0 && r0.residual <= 1.0e-8);
    let nc = linalg_cg::iterate_cg(a[..], b[..], 2, 1, 1.0e-12);
    assert(!nc.ok && nc.rc == 4);
    assert(linalg_cg::cg_diagnostic(4) == "maximum iterations exceeded");
    print("E2E OK");
}
