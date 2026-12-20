import std;
import agent_trace from "..";

fn main() {
    let rt = [1, 2, 3];
    let rh = [101, 202, 303];
    let ok = agent_trace::replay_calls(rt[..], rh[..], rt[..], rh[..]);
    assert(ok.ok && ok.matched_steps == 3 && ok.diverge_at == -1);

    let ah = [101, 999, 303];
    let div = agent_trace::replay_calls(rt[..], rh[..], rt[..], ah[..]);
    assert(!div.ok && div.rc == 2 && div.matched_steps == 1 && div.diverge_at == 1);
    assert(agent_trace::trace_diagnostic(div.rc) == "replay diverged from recorded tool trace");

    let short_t = [1];
    let b1 = agent_trace::replay_calls(rt[..], rh[..], short_t[..], rh[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(agent_trace::trace_diagnostic(0) == "ok");
    assert(agent_trace::trace_diagnostic(1) == "trace length mismatch or empty trace");
    print("E2E OK");
}
