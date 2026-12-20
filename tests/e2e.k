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
    print("E2E OK");
}
