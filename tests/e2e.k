import std;
import math;
import vision_camera from "..";

fn main() {
    let p1 = vision_camera::calibrate(500.0, 500.0, 320.0, 240.0, 1.0, 0.5, 5.0, 640, 480);
    // Scale (x,y,z) by 2 -> identical (u,v)
    let p2 = vision_camera::calibrate(500.0, 500.0, 320.0, 240.0, 2.0, 1.0, 10.0, 640, 480);
    assert(p1.ok && p1.in_frame && abs(p1.u - 420.0) < 1.0e-12 && abs(p1.u - p2.u) < 1.0e-12 && abs(p1.v - p2.v) < 1.0e-12);

    let bad = vision_camera::calibrate(500.0, 500.0, 320.0, 240.0, 1.0, 1.0, 0.0, 640, 480);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_camera::camera_diagnostic(bad.rc) == "invalid camera intrinsics, image size, or non-positive depth Z");
    print("E2E OK");
}
