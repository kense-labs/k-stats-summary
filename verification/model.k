import std;
import stats_summary from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
import math;
fn main() {
    var k = 0;
    for mask in 81 { for degree in 7 {
        var xs: f64[4] = [0.0; 4]; var code = mask; var n = 0; var sum = 0;
        for i in 4 {
            let digit = code % 3; code /= 3;
            if digit == 2 { xs[i] = sqrt(-1.0); } else { n += 1; sum += digit; xs[i] = digit; }
        }
        var s = stats_summary::Summary { count: 9, .. }; let rc = stats_summary::describe(xs[..], degree - 1, s);
        let want = degree > 0 && degree <= n;
        var ok = s.count == 9 && !s.defined;
        if want {
            let expected = (sum * (n - sum) as f64) / (n * (n - degree + 1));
            ok = s.defined && s.count == n && s.missing == 4 - n && abs(s.mean * n - sum) < 1.0e-12 && abs(s.variance - expected) < 1.0e-12;
        }
        law(k, want, rc == 0, ok); k += 1;
    } }
}
