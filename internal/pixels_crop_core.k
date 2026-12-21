namespace pixels_crop_core;

import std;

inline fn clamp_idx(v: i64, hi: i64) -> i64 {
    if v < 0 { return 0; }
    if v >= hi { return hi - 1; }
    return v;
}

inline fn sample_grid(src_w: i64, src_h: i64, x: i64, y: i64, policy: i64, fill_val: i64) -> i64 {
    if x >= 0 && x < src_w && y >= 0 && y < src_h {
        return (y * src_w + x + 1) * 10;
    }
    if policy == 1 {
        let cx = clamp_idx(x, src_w);
        let cy = clamp_idx(y, src_h);
        return (cy * src_w + cx + 1) * 10;
    }
    return fill_val;
}
