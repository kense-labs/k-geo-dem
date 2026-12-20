import std;
import geo_dem from "..";

fn main() {
    var g = geo_dem::DemGrid { rows: 2, cols: 2, .. };
    g.cells[0] = 100; g.cells[1] = 200;
    g.cells[2] = 300; g.cells[3] = 400;
    let mid = geo_dem::elevation(g, 500, 500);
    assert(mid.ok && mid.elevation_m == 250);

    g.cells[3] = -32768;
    let nd = geo_dem::elevation(g, 500, 500);
    assert(!nd.ok && nd.rc == 3);
    assert(geo_dem::dem_diagnostic(nd.rc) == "nodata_cell_encountered");

    var g2 = geo_dem::DemGrid { rows: 2, cols: 2, .. };
    g2.cells[0] = 10; g2.cells[1] = 20; g2.cells[2] = 30; g2.cells[3] = 40;
    let c = geo_dem::elevation(g2, 1000, 0);
    assert(c.ok && c.elevation_m == 20);
    print("E2E OK");
}
