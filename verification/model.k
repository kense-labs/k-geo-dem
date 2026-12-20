import std;
import geo_dem from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs:  const i64[4] = [-100, 0, 500, 1100];
    let z3s: const i64[4] = [400, 200, -32768, 100];
    for xi in 0..4 {
        for zi in 0..4 {
            var g = geo_dem::DemGrid { rows: 2, cols: 2, .. };
            g.cells[0] = 100; g.cells[1] = 200;
            g.cells[2] = 300; g.cells[3] = z3s[zi];
            let in_bounds = xs[xi] >= 0 && xs[xi] <= 1000;
            let no_nd = z3s[zi] != -32768;
            let exp = in_bounds && no_nd;
            let r = geo_dem::elevation(g, xs[xi], 500);
            let post = if exp { r.rc == 0 && r.elevation_m >= 100 && r.elevation_m <= 400 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
