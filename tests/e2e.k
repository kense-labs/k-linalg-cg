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
    print("E2E OK");
}
