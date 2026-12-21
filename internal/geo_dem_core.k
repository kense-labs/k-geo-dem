namespace geo_dem_core;

import std;

inline fn bilerp_e3(z00: i64, z10: i64, z01: i64, z11: i64, fx_e3: i64, fy_e3: i64) -> i64 {
    let w00 = (1000 - fx_e3) * (1000 - fy_e3);
    let w10 = fx_e3 * (1000 - fy_e3);
    let w01 = (1000 - fx_e3) * fy_e3;
    let w11 = fx_e3 * fy_e3;
    return (z00 * w00 + z10 * w10 + z01 * w01 + z11 * w11) / 1000000;
}
