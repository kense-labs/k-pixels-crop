import std;
import pixels_crop from "..";

fn main() {
    var s = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: 1, y: 1, cw: 2, ch: 2, policy: 0, fill_val: 0 };
    let r = pixels_crop::crop_rect(s);
    assert(r.ok && r.rc == 0 && r.out_w == 2 && r.out_h == 2 && r.oob_pixels == 0);

    var bad = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: 3, y: 0, cw: 2, ch: 2, policy: 0, fill_val: 0 };
    let e = pixels_crop::crop_rect(bad);
    assert(!e.ok && e.rc == 3);
    assert(pixels_crop::crop_diagnostic(e.rc) == "crop_rect_out_of_bounds");

    var padded = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: 3, y: 0, cw: 2, ch: 2, policy: 2, fill_val: 5 };
    let r2 = pixels_crop::crop_rect(padded);
    assert(r2.ok && r2.oob_pixels == 2);
    assert(pixels_crop::crop_diagnostic(0) == "ok");
    assert(pixels_crop::crop_diagnostic(1) == "invalid_dimensions");
    assert(pixels_crop::crop_diagnostic(2) == "invalid_boundary_policy");
    assert(pixels_crop::crop_diagnostic(3) == "crop_rect_out_of_bounds");
    assert(pixels_crop::crop_diagnostic(99) == "unknown_error");
    var cov_s_1 = pixels_crop::CropSpec { src_w: 0, src_h: 4, x: 1, y: 1, cw: 2, ch: 2, policy: 0, fill_val: 0 };
    let cov_r_1 = pixels_crop::crop_rect(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: 1, y: 1, cw: 2, ch: 2, policy: -1, fill_val: 0 };
    let cov_r_2 = pixels_crop::crop_rect(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    var cov_cl = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: -1, y: -1, cw: 6, ch: 6, policy: 1, fill_val: 0 };
    let cov_rc = pixels_crop::crop_rect(cov_cl);
    assert(cov_rc.ok && cov_rc.oob_pixels == 20);
    print("E2E OK");
}
