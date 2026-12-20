import std;
import vector_triangulate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs: i64[4] = [0, 10, 10, 0];
    let ys: i64[4] = [0, 0, 10, 10];
    let zs: i64[4] = [0, 0, 0, 0];
    for n in 1..5 {
        for flat in 0..2 {
            let res = if flat == 0 {
                vector_triangulate::triangulate(xs[..], ys[..], n)
            } else {
                vector_triangulate::triangulate(xs[..], zs[..], n)
            };
            let exp = (n >= 3) && (flat == 0);
            let post = if exp {
                res.rc == 0 && res.triangle_count == n - 2 && res.area2 > 0
            } else {
                res.rc > 0 && res.triangle_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
