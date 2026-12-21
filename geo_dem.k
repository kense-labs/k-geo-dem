namespace geo_dem;

import std;
import .internal.geo_dem_core;

struct DemGrid {
    rows:  i64     = 0,
    cols:  i64     = 0,
    cells: i64[64] = [0; 64],
}

struct ElevationSample {
    ok:          bool = false,
    rc:          i64  = 0,
    elevation_m: i64  = 0,
}

inline fn dem_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_dem_grid"; }
    if rc == 2 { return "sample_out_of_bounds"; }
    return "nodata_cell_encountered";
}

inline fn elevation(g: DemGrid&, x_e3: i64, y_e3: i64) -> ElevationSample {
    if g.rows < 2 || g.cols < 2 || g.rows * g.cols > 64 {
        return ElevationSample { ok: false, rc: 1, .. };
    }
    let max_x = (g.cols - 1) * 1000;
    let max_y = (g.rows - 1) * 1000;
    if x_e3 < 0 || x_e3 > max_x || y_e3 < 0 || y_e3 > max_y {
        return ElevationSample { ok: false, rc: 2, .. };
    }
    var cx = x_e3 / 1000;
    var cy = y_e3 / 1000;
    var fx = x_e3 - cx * 1000;
    var fy = y_e3 - cy * 1000;
    if cx == g.cols - 1 { cx = g.cols - 2; fx = 1000; }
    if cy == g.rows - 1 { cy = g.rows - 2; fy = 1000; }
    let r0 = cy * g.cols + cx;
    let r1 = r0 + g.cols;
    let z00 = g.cells[r0 & 63];
    let z10 = g.cells[(r0 + 1) & 63];
    let z01 = g.cells[r1 & 63];
    let z11 = g.cells[(r1 + 1) & 63];
    if z00 == -32768 || z10 == -32768 || z01 == -32768 || z11 == -32768 {
        return ElevationSample { ok: false, rc: 3, .. };
    }
    let z = geo_dem_core::bilerp_e3(z00, z10, z01, z11, fx, fy);
    return ElevationSample { ok: true, rc: 0, elevation_m: z };
}
