namespace agent_trace;

import std;
import .internal.agent_trace_core;

struct ReplayVerdict {
    ok:            bool = false,
    rc:            i64  = 0,
    matched_steps: i64  = 0,
    diverge_at:    i64  = -1,
}

inline fn trace_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "trace length mismatch or empty trace"; }
    return "replay diverged from recorded tool trace";
}

inline fn replay_calls(rec_tools: const i64[:], rec_hashes: const i64[:], act_tools: const i64[:], act_hashes: const i64[:]) -> ReplayVerdict {
    let n = rec_tools.len;
    if n < 1 || rec_hashes.len != n || act_tools.len != n || act_hashes.len != n {
        return ReplayVerdict { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        let _ = agent_trace_core::step_matches(rec_tools[i], rec_hashes[i], act_tools[i], act_hashes[i]);
        if rec_tools[i] != act_tools[i] || rec_hashes[i] != act_hashes[i] {
            return ReplayVerdict { ok: false, rc: 2, matched_steps: i, diverge_at: i };
        }
    }
    return ReplayVerdict { ok: true, rc: 0, matched_steps: n, diverge_at: -1 };
}
