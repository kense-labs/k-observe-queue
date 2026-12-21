namespace observe_queue;

import std;

struct Queue { limit: i64, data: u8[..255][64] = [default<u8[..255]>(); 64], head: i64 = 0, n: i64 = 0, used: i64 = 0, dropped: i64 = 0, busy: bool = false, closed: bool = false }
inline fn enqueue_log(q: Queue&, text: const u8[:]) -> bool {
    if q.closed || q.n == 64 || text.len > 255 || text.len > q.limit - q.used { q.dropped += 1; return false; }
    q.data[(q.head + q.n) % 64] = text; q.used += text.len; q.n += 1; return true;
}
inline fn start(q: Queue&, out: u8[>..]&) -> bool {
    if q.busy || q.n == 0 { return false; } q.busy = true; out.append(q.data[q.head]); return true;
}
inline fn finish(q: Queue&) -> bool {
    if !q.busy { return false; } q.used -= q.data[q.head].len; q.n -= 1; q.head = (q.head + 1) % 64; q.busy = false; return true;
}
inline fn close(q: Queue&) -> bool { q.closed = true; return q.n == 0; }
