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
    print("E2E OK");
}
