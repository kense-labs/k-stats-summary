namespace stats_summary;
import std;
import math;
struct Summary { count: i64 = 0, missing: i64 = 0, low: f64 = 0.0, high: f64 = 0.0, mean: f64 = 0.0, variance: f64 = 0.0, deviation: f64 = 0.0, defined: bool = false, }
fn summary_diagnostic(rc: i64) -> const u8[:] {
    if rc == 1 { return "negative degrees of freedom"; } if rc == 2 { return "infinite observation"; } if rc == 3 { return "undefined"; } if rc == 4 { return "variance out of range"; } return "ok";
}
fn describe(xs: const f64[:], ddof: i64, out: Summary&) -> i64 {
    if ddof < 0 { return 1; }
    var s = Summary { .. }; var scale = 0.0;
    for x in xs {
        if is_nan(x) { s.missing += 1; continue; }
        if !is_finite(x) { return 2; }
        if s.count == 0 { s.low = x; s.high = x; } else { s.low = min(s.low, x); s.high = max(s.high, x); }
        scale = max(scale, abs(x)); s.count += 1;
    }
    if s.count <= ddof { return 3; }
    var anchor = 0.0;
    if s.low > 0.0 || s.high < 0.0 { anchor = s.low; scale = s.high - s.low; s.mean = anchor; }
    if scale > 0.0 {
        var sum = 0.0; var comp = 0.0;
        for x in xs { if !is_nan(x) {
            let v = (x - anchor) / scale; let next = sum + v;
            if abs(sum) >= abs(v) { comp += (sum - next) + v; } else { comp += (v - next) + sum; }
            sum = next;
        } }
        let mean = (sum + comp) / s.count;
        s.mean = anchor + mean * scale;
        var squares = 0.0;
        for x in xs { if !is_nan(x) { let diff = (x - anchor) / scale - mean; squares += diff * diff; } }
        s.deviation = scale * sqrt(squares / (s.count - ddof));
        s.variance = s.deviation * s.deviation;
        if !is_finite(s.variance) || !is_finite(s.mean) { return 4; }
    }
    s.defined = true; out = s; return 0;
}
