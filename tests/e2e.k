import std;
import event_tasklet from "..";

fn main() {
    var t = event_tasklet::TaskletRunner { remaining_steps: 5, .. };
    let s1 = event_tasklet::run_one(t, 3);
    assert(s1.ok && !s1.finished && s1.remaining_after == 2 && t.yields == 1);
    let s2 = event_tasklet::run_one(t, 2);
    assert(s2.ok && s2.finished && s2.remaining_after == 0 && t.completed == 1);

    let empty = event_tasklet::run_one(t, 2);
    assert(!empty.ok && empty.rc == 2);
    assert(event_tasklet::tasklet_diagnostic(empty.rc) == "no runnable tasklet pending");
    let e1 = event_tasklet::run_one(t, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
