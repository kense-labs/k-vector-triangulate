namespace vector_triangulate_core;

import std;

inline fn shoelace_area2(xs: const i64[:], ys: const i64[:], n: i64) -> i64 {
    var sum: i64 = 0;
    for i in 0..n {
        let j = if i + 1 == n { 0 } else { i + 1 };
        sum += xs[i] * ys[j] - xs[j] * ys[i];
    }
    return sum;
}
