namespace vision_camera;

import std;
import .internal.vision_camera_core;

struct Projection {
    ok:       bool = false,
    rc:       i64  = 0,
    u:        f64  = 0.0,
    v:        f64  = 0.0,
    in_frame: bool = false,
}

inline fn camera_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid camera intrinsics, image size, or non-positive depth Z";
}

inline fn calibrate(fx: f64, fy: f64, cx: f64, cy: f64, x: f64, y: f64, z: f64, img_w: i64, img_h: i64) -> Projection {
    if fx <= 0.0 || fy <= 0.0 || z <= 1.0e-9 || img_w < 1 || img_h < 1 {
        return Projection { ok: false, rc: 1, .. };
    }
    let u = vision_camera_core::project_axis(fx, x, z, cx);
    let v = vision_camera_core::project_axis(fy, y, z, cy);
    let inside = u >= 0.0 && u <= (img_w * 1.0) && v >= 0.0 && v <= (img_h * 1.0);
    return Projection { ok: true, rc: 0, u: u, v: v, in_frame: inside };
}
