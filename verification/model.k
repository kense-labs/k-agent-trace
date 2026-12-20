import std;
import agent_trace from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rt = [1, 2, 3];
    let rh = [10, 20, 30];
    for t_ok in 0..2 {
        for h_div in 0..4 {
            let at = if t_ok == 1 { [1, 2, 3] } else { [1, 9, 3] };
            let ah = [
                if h_div == 1 { 99 } else { 10 },
                if h_div == 2 { 99 } else { 20 },
                if h_div == 3 { 99 } else { 30 },
            ];
            let res = agent_trace::replay_calls(rt[..], rh[..], at[..], ah[..]);
            let expected = t_ok == 1 && h_div == 0;
            let post = if expected {
                res.rc == 0 && res.matched_steps == 3 && res.diverge_at == -1
            } else {
                res.rc == 2 && res.diverge_at >= 0 && res.diverge_at < 3
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
