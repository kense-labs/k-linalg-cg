import std;
import math;
import linalg_cg from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 1, 2, 6];
    for ni in 0..4 {
        let n = ns[ni];
        for spd in 0..2 {
            for max_it in 0..2 {
                let nn = if n < 1 { 1 } else { n };
                var a: f64[>..] = [];
                var b: f64[>..] = [];
                for r in 0..nn {
                    for c in 0..nn {
                        a.push(if r == c { if spd == 1 { 4.0 } else { -2.0 } } else { 0.0 });
                    }
                    b.push(8.0);
                }
                let mi = if max_it == 0 { 0 } else { 12 };
                let res = linalg_cg::iterate_cg(a[..], b[..], n, mi, 1.0e-8);
                let exp = n >= 1 && n <= 6 && spd == 1 && mi > 0;
                let post = if exp {
                    res.rc == 0 && res.residual <= 1.0e-8 && abs(res.x[0] - 2.0) < 1.0e-7
                } else {
                    res.rc > 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
