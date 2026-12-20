import std;
import verify_contract from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pre_i in 0..2 {
        for post_i in 0..2 {
            for to_i in 0..2 {
                for st_i in 0..2 {
                    let pre = pre_i == 1;
                    let po = post_i == 1;
                    let to = to_i == 1;
                    let st = st_i == 1;
                    let exp = !to && (if pre { po } else { !st });
                    let r = verify_contract::check_contract(pre, po, to, st);
                    let p = if exp { r.rc == 0 && r.vacuous == !pre } else { r.rc > 0 };
                    law(idx, exp, r.ok, p);
                    idx += 1;
                }
            }
        }
    }
}
