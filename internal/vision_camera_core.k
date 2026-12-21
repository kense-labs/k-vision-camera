namespace vision_camera_core;

import std;

inline fn project_axis(f: f64, coord: f64, z: f64, center: f64) -> f64 {
    return f * (coord / z) + center;
}
