namespace async_semaphore;

import std;
import tasks;

struct Semaphore { capacity: i64, used: i64 = 0, next_id: i64 = 1, tickets: i64[64] = [0; 64] }
fn semaphore_diagnostic(s: Semaphore&) -> const u8[:] {
    if s.capacity < 1 || s.capacity > 64 { return "invalid capacity"; }
    if s.used >= s.capacity || s.next_id == 9223372036854775807 { return "unavailable"; } return "";
}
fn acquire_permit(s: Semaphore&) -> i64 {
    if semaphore_diagnostic(s).len != 0 { return 0; }
    let id = s.next_id; s.next_id += 1; s.tickets[s.used] = id; s.used += 1; return id;
}
fn release_permit(s: Semaphore&, id: i64) -> bool {
    for i in s.used { if s.tickets[i] == id { s.used -= 1; s.tickets[i] = s.tickets[s.used]; return true; } }
    return false;
}
