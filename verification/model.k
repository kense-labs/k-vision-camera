import std;
import math;
import vision_camera from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let zs = [0.0, 2.0, 4.0];
    let ws = [0, 1, 100];
    for zi in 0..3 {
        let z = zs[zi];
        for wi in 0..3 {
            let w = ws[wi];
            let res = vision_camera::calibrate(100.0, 100.0, 50.0, 50.0, 0.0, 0.0, z, w, 100);
            let expected = z > 0.0 && w >= 1;
            let post = if expected {
                res.rc == 0 && abs(res.u - 50.0) < 1.0e-12 && res.in_frame == (w >= 50)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
