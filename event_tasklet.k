namespace event_tasklet;

import std;
import .internal.event_tasklet_core;

struct TaskletRunner {
    remaining_steps: i64 = 0,
    completed:       i64 = 0,
    yields:          i64 = 0,
}

struct StepOutcome {
    ok:              bool = false,
    rc:              i64  = 0,
    finished:        bool = false,
    remaining_after: i64  = 0,
}

inline fn tasklet_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid slice budget"; }
    return "no runnable tasklet pending";
}

inline fn run_one(r: TaskletRunner&, slice_budget: i64) -> StepOutcome {
    if slice_budget <= 0 {
        return StepOutcome { ok: false, rc: 1, remaining_after: r.remaining_steps, .. };
    }
    if r.remaining_steps <= 0 {
        return StepOutcome { ok: false, rc: 2, remaining_after: 0, .. };
    }
    let rem = r.remaining_steps;
    let done = rem <= slice_budget;
    r.remaining_steps = event_tasklet_core::consume_steps(rem, slice_budget);
    if done { r.completed += 1; } else { r.yields += 1; }
    return StepOutcome { ok: true, rc: 0, finished: done, remaining_after: r.remaining_steps };
}
