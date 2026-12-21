namespace linalg_cg;

import std;
import math;
import .internal.linalg_cg_core;

struct CgResult {
    ok:       bool   = false,
    rc:       i64    = 0,
    iters:    i64    = 0,
    residual: f64    = 0.0,
    x:        f64[6] = [0.0; 6],
}

inline fn cg_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid solver parameters"; }
    if rc == 2 { return "input dimension mismatch"; }
    if rc == 3 { return "non-positive curvature encountered"; }
    return "maximum iterations exceeded";
}

inline fn iterate_cg(a: const f64[:], b: const f64[:], n: i64, max_iter: i64, tol: f64) -> CgResult {
    if n < 1 || n > 6 || max_iter < 1 || tol <= 0.0 {
        return CgResult { ok: false, rc: 1, .. };
    }
    if a.len != n * n || b.len != n {
        return CgResult { ok: false, rc: 2, .. };
    }
    var am: f64[64] = [0.0; 64];
    for idx in 0..a.len { am[idx & 63] = a[idx]; }
    var out = CgResult { .. };
    var r:  f64[6] = [0.0; 6];
    var p:  f64[6] = [0.0; 6];
    var ap: f64[6] = [0.0; 6];
    for i in 0..n {
        r[i] = b[i];
        p[i] = b[i];
    }
    var rs_old = linalg_cg_core::dot(r[..], r[..], n);
    if sqrt(rs_old) <= tol {
        out.ok = true;
        out.residual = sqrt(rs_old);
        return out;
    }
    for it in 1..(max_iter + 1) {
        linalg_cg_core::matvec(am, p[..], ap[..], n);
        let pap = linalg_cg_core::dot(p[..], ap[..], n);
        if pap <= 1.0e-14 {
            return CgResult { ok: false, rc: 3, iters: it, .. };
        }
        let alpha = rs_old / pap;
        for i in 0..n {
            out.x[i] += alpha * p[i];
            r[i] -= alpha * ap[i];
        }
        let rs_new = linalg_cg_core::dot(r[..], r[..], n);
        out.iters = it;
        out.residual = sqrt(rs_new);
        if out.residual <= tol {
            out.ok = true;
            out.rc = 0;
            return out;
        }
        let beta = rs_new / rs_old;
        for i in 0..n { p[i] = r[i] + beta * p[i]; }
        rs_old = rs_new;
    }
    out.ok = false;
    out.rc = 4;
    return out;
}
