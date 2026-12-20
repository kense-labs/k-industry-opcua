import std;
import industry_opcua from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nss: const i64[2] = [-1, 2];
    let ids: const i64[2] = [0, 100];
    let sts: const i64[4] = [0, 1, 2, 3];
    for ni in 0..2 {
        for ii in 0..2 {
            for si in 0..4 {
                let exp = nss[ni] >= 0 && ids[ii] > 0 && sts[si] == 0;
                let r = industry_opcua::read_node(nss[ni], ids[ii], 777, sts[si]);
                let post = if exp { r.rc == 0 && r.value == 777 && r.quality_good } else { r.rc > 0 && !r.quality_good };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
