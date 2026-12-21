namespace event_tasklet_core;

import std;

inline fn consume_steps(rem: i64, budget: i64) -> i64 {
    if rem <= budget { return 0; }
    return rem - budget;
}
