namespace vector_triangulate_core;

import std;

fn shoelace_area2(xs: const i64[:], ys: const i64[:], n: i64) -> i64 {
    var sum: i64 = 0;
    for i in 0..n {
        let j = (i + 1) % n;
        sum += xs[i] * ys[j] - xs[j] * ys[i];
    }
    return sum;
}
