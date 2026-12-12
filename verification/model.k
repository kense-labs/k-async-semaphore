import std;
import async_semaphore from "..";
import os;
async fn job(x: i64, ms: i64) -> i64 { let _ = await delay_ms(ms); return x; }

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var s = async_semaphore::Semaphore { 2, .. }; var n = 0; var valid = true; var ok = false; var expect = false; var ids: i64[8] = [0; 8];
        for j in 8 { if (i & (1 << j)) == 0 { expect = n < 2; let x = async_semaphore::acquire_permit(s); ok = x != 0; if expect { ids[n] = x; n += 1; } }
            else { expect = n > 0; let x = if n > 0 { ids[n - 1] } else { 0 }; ok = async_semaphore::release_permit(s, x); if expect { n -= 1; } valid = valid && !async_semaphore::release_permit(s, x); }
            valid = valid && ok == expect && n == s.used; }
        law(i, expect, ok, valid); }
}
