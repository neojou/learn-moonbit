// Whitebox tests run within the package scope.
// Use them to validate internal helpers or invariants.
// Keep them focused; public behavior belongs in `_test.mbt`.

test {
    assert_eq(num_water_bottles(9, 3), Some(13)) // 9 + 3 + 1 = 13
    assert_eq(num_water_bottles(15, 4), Some(19))
    assert_eq(num_water_bottles(14, 5), Some(17))
}


test "benchmark num_water_bottles" (b : @bench.T) {
    fn run(name : String, f : (Int, Int) -> Int) -> Unit {
      b.bench(name~, fn() {
        let mut acc = 0
        for i = 100; i < 1100; i = i + 1 {
          acc += f(i * 10000, 3)
        }
        b.keep(acc)
      })
    }

    run("v1_exchange_one_only_each_time", num_water_bottles1)
    run("v2_video_loop", num_water_bottles2)
    run("v3_refine_loop", num_water_bottles3)
    run("v4_recursive", num_water_bottles4)
    run("v5_formula", num_water_bottles5)
}

// 1. 定義專屬 Trait（第一個參數傳入 Self，方便自動推導型別並消除警告）
priv trait Solver {
  solve(Self, Int, Int) -> Int
}

// 2. 定義五個空結構體並實作 Solver
priv struct V1 {}
priv struct V2 {}
priv struct V3 {}
priv struct V4 {}
priv struct V5 {}

impl Solver for V1 with solve(_, b, e) { num_water_bottles1(b, e) }
impl Solver for V2 with solve(_, b, e) { num_water_bottles2(b, e) }
impl Solver for V3 with solve(_, b, e) { num_water_bottles3(b, e) }
impl Solver for V4 with solve(_, b, e) { num_water_bottles4(b, e) }
impl Solver for V5 with solve(_, b, e) { num_water_bottles5(b, e) }

// 3. 將泛型輔助函式放在頂層（Top-level）
fn[S : Solver] run_bench(b : @bench.T, name : String, solver : S) -> Unit {
  b.bench(name~, fn() {
    let mut acc = 0
    for i = 100; i < 1100; i = i + 1 {
      acc += solver.solve(i * 10000, 3)
    }
    b.keep(acc)
  })
}

// 4. 在 test 區塊中呼叫（零警告、零錯誤，且會觸發單態化！）
test "benchmark num_water_bottles_monomorphized" (b : @bench.T) {
  run_bench(b, "v1_exchange_one_only_each_time", V1::{})
  run_bench(b, "v2_video_loop", V2::{})
  run_bench(b, "v3_refine_loop", V3::{})
  run_bench(b, "v4_recursive", V4::{})
  run_bench(b, "v5_formula", V5::{})
}

