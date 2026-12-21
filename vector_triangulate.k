namespace vector_triangulate;

import std;
import .internal.vector_triangulate_core;

struct TriangulateResult {
    ok:             bool = false,
    rc:             i64  = 0,
    triangle_count: i64  = 0,
    area2:          i64  = 0,
    ccw:            bool = false,
}

inline fn triangulate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vertex_count"; }
    if rc == 2 { return "degenerate_zero_area_polygon"; }
    return "unknown_error";
}

inline fn triangulate(xs: const i64[:], ys: const i64[:], n: i64) -> TriangulateResult {
    if n < 3 || n > 16 {
        return TriangulateResult { ok: false, rc: 1, .. };
    }
    if xs.len < n || ys.len < n {
        return TriangulateResult { ok: false, rc: 1, .. };
    }
    let a2 = vector_triangulate_core::shoelace_area2(xs, ys, n);
    if a2 == 0 {
        return TriangulateResult { ok: false, rc: 2, .. };
    }
    return TriangulateResult {
        ok:             true,
        rc:             0,
        triangle_count: n - 2,
        area2:          abs(a2),
        ccw:            a2 > 0,
    };
}
