import std;
import observe_queue from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var q = observe_queue::Queue { i / 16 + 1, .. }; observe_queue::enqueue_log(q, "x"); var b: u8[>..] = []; observe_queue::start(q, b);
        let n = i % 16; let ok = observe_queue::enqueue_log(q, "abcdefghijklmnop"[..n]);
        law(i, n <= i / 16, ok, q.busy && b[..] == "x" && q.used == (if ok { 1 + n } else { 1 }) && q.dropped == (if ok { 0 } else { 1 })); }
}
