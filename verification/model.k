import std;
import event_tasklet from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for rem in 0..5 {
        for bud in 0..4 {
            var t = event_tasklet::TaskletRunner { remaining_steps: rem, .. };
            let exp = bud > 0 && rem > 0;
            let want_done = rem <= bud;
            let want_rem = if want_done { 0 } else { rem - bud };
            let r = event_tasklet::run_one(t, bud);
            let post = if exp {
                r.rc == 0 && r.finished == want_done && r.remaining_after == want_rem && t.remaining_steps == want_rem
            } else {
                r.rc > 0 && t.remaining_steps == rem
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
