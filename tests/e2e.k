import std;
import stats_summary from "..";
import math;
fn main() {
    var s = stats_summary::Summary { .. }; var other = stats_summary::Summary { .. };
    let equal = [1.0e300, 1.0e300, 1.0e300];
    assert(stats_summary::describe(equal[..], 1, s) == 0 && s.variance == 0.0 && s.mean == 1.0e300);
    let sample = [1.0, sqrt(-1.0), 2.0, 3.0];
    assert(stats_summary::describe(sample[..], 1, other) == 0 && other.count == 3 && other.missing == 1 && other.mean == 2.0 && abs(other.variance - 1.0) < 1.0e-12);
    assert(stats_summary::summary_diagnostic(stats_summary::describe(sample[..], 3, s)) == "undefined" && s.mean == 1.0e300);
    let huge = [-1.0e300, 1.0e300]; assert(stats_summary::describe(huge[..], 0, s) == 4 && s.mean == 1.0e300);
    var seed = 23; var xs: f64[64] = [0.0; 64]; var total = 0; var squares = 0;
    for i in 64 { seed = (seed * 48271) % 2147483647; let x = seed % 201 - 100; xs[i] = x; total += x; squares += x * x; }
    assert(stats_summary::describe(xs[..], 1, s) == 0);
    let expected = (64 * squares - total * total) / (64.0 * 63.0);
    assert(abs(s.mean - total / 64.0) < 1.0e-12 && abs(s.variance - expected) < 1.0e-9);
    let shifted = [1.0e16, 1.0e16 + 2.0]; assert(stats_summary::describe(shifted[..], 0, s) == 0 && s.variance == 1.0);
    print("E2E OK");
}
