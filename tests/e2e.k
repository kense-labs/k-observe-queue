import std;
import observe_queue from "..";

fn main() {
    var q = observe_queue::Queue { 4, .. }; assert(observe_queue::enqueue_log(q, "aa") && observe_queue::enqueue_log(q, "bb"));
    var b: u8[>..] = []; assert(observe_queue::start(q, b) && !observe_queue::enqueue_log(q, "c") && !observe_queue::close(q) && observe_queue::finish(q));
    assert(observe_queue::start(q, b) && observe_queue::finish(q) && observe_queue::close(q) && b[..] == "aabb" && q.dropped == 1);
    print("E2E OK");
}
