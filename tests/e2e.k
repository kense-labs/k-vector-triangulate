import std;
import vector_triangulate from "..";

fn main() {
    let xs: i64[4] = [0, 10, 10, 0];
    let ys: i64[4] = [0, 0, 10, 10];
    let r = vector_triangulate::triangulate(xs[..], ys[..], 4);
    assert(r.ok && r.triangle_count == 2 && r.area2 == 200 && r.ccw);

    let e = vector_triangulate::triangulate(xs[..], ys[..], 2);
    assert(!e.ok && e.rc == 1);
    assert(vector_triangulate::triangulate_diagnostic(e.rc) == "invalid_vertex_count");

    let flat_y: i64[4] = [0, 0, 0, 0];
    let e2 = vector_triangulate::triangulate(xs[..], flat_y[..], 4);
    assert(!e2.ok && e2.rc == 2);
    assert(vector_triangulate::triangulate_diagnostic(0) == "ok");
    assert(vector_triangulate::triangulate_diagnostic(1) == "invalid_vertex_count");
    assert(vector_triangulate::triangulate_diagnostic(2) == "degenerate_zero_area_polygon");
    assert(vector_triangulate::triangulate_diagnostic(99) == "unknown_error");
    let cov_e1 = vector_triangulate::triangulate(xs[..], ys[..], 5);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
