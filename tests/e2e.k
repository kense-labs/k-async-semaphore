import std;
import async_semaphore from "..";
import os;
async fn job(x: i64, ms: i64) -> i64 { let _ = await delay_ms(ms); return x; }

async fn main() {
    var s = async_semaphore::Semaphore { 1, .. }; let a = async_semaphore::acquire_permit(s); assert(a > 0 && async_semaphore::acquire_permit(s) == 0);
    let result = await job(a, 1); assert(async_semaphore::release_permit(s, result) && !async_semaphore::release_permit(s, result));
    assert(async_semaphore::acquire_permit(s) > a);
    print("E2E OK");
}
