namespace agent_trace_core;

import std;

inline fn step_matches(t1: i64, h1: i64, t2: i64, h2: i64) -> bool {
    return t1 == t2 && h1 == h2;
}
