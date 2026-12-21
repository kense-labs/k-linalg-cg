namespace linalg_cg_core;

import std;
import math;

inline fn matvec(a: const f64[64]&, x: const f64[:], out: f64[:], n: i64) {
    for i in 0..n {
        let in_off = i * n;
        var s = 0.0;
        for j in 0..n { s += a[(in_off + j) & 63] * x[j]; }
        out[i] = s;
    }
}

inline fn dot(x: const f64[:], y: const f64[:], n: i64) -> f64 {
    var s = 0.0;
    for i in 0..n { s += x[i] * y[i]; }
    return s;
}
