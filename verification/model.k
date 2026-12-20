import std;
import pixels_crop from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs:  i64[2] = [-1, 2];
    let cws: i64[2] = [0, 3];
    for xi in 0..2 {
        for cwi in 0..2 {
            for pol in 0..4 {
                let x = xs[xi];
                let cw = cws[cwi];
                var s = pixels_crop::CropSpec { src_w: 4, src_h: 4, x: x, y: 0, cw: cw, ch: 2, policy: pol, fill_val: 7 };
                let res = pixels_crop::crop_rect(s);
                let in_b = x >= 0 && x + cw <= 4;
                let exp = (cw > 0) && (pol >= 0 && pol <= 2) && (pol != 0 || in_b);
                let post = if exp {
                    res.rc == 0 && res.out_w == cw && res.out_h == 2
                } else {
                    res.rc > 0 && res.out_w == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
