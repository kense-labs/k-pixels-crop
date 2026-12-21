namespace pixels_crop;

import std;
import .internal.pixels_crop_core;

struct CropSpec {
    src_w:    i64 = 4,
    src_h:    i64 = 4,
    x:        i64 = 0,
    y:        i64 = 0,
    cw:       i64 = 2,
    ch:       i64 = 2,
    policy:   i64 = 0,
    fill_val: i64 = 0,
}

struct CropResult {
    ok:         bool = false,
    rc:         i64  = 0,
    out_w:      i64  = 0,
    out_h:      i64  = 0,
    pixel_sum:  i64  = 0,
    oob_pixels: i64  = 0,
}

inline fn crop_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_dimensions"; }
    if rc == 2 { return "invalid_boundary_policy"; }
    if rc == 3 { return "crop_rect_out_of_bounds"; }
    return "unknown_error";
}

inline fn crop_rect(req: CropSpec&) -> CropResult {
    if req.src_w <= 0 || req.src_h <= 0 || req.cw <= 0 || req.ch <= 0 || req.cw > 64 || req.ch > 64 {
        return CropResult { ok: false, rc: 1, .. };
    }
    if req.policy < 0 || req.policy > 2 {
        return CropResult { ok: false, rc: 2, .. };
    }
    if req.policy == 0 && (req.x < 0 || req.y < 0 || req.x + req.cw > req.src_w || req.y + req.ch > req.src_h) {
        return CropResult { ok: false, rc: 3, .. };
    }
    var sum: i64 = 0;
    var oob: i64 = 0;
    for dy in 0..req.ch {
        for dx in 0..req.cw {
            let sx = req.x + dx;
            let sy = req.y + dy;
            if sx < 0 || sx >= req.src_w || sy < 0 || sy >= req.src_h {
                oob += 1;
            }
            sum += pixels_crop_core::sample_grid(req.src_w, req.src_h, sx, sy, req.policy, req.fill_val);
        }
    }
    return CropResult { ok: true, rc: 0, out_w: req.cw, out_h: req.ch, pixel_sum: sum, oob_pixels: oob };
}
