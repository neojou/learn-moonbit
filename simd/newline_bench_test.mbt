/// 純量版：逐位元組比對 '\n'
fn count_newlines_scalar(data : BytesView) -> Int32 {
  let mut count = 0
  for i in 0..<data.length() {
    if data[i] == b'\n' {
      count += 1
    }
  }
  count
}

/// SIMD 版：用 v128le 一次比對 16 個位元組，不足 16 位元組的尾巴逐一收尾
fn count_newlines_simd(data : BytesView) -> Int32 {
  let nl = @core_simd.i8x16_splat(b'\n')
  let mut count = 0
  for rest = data {
    match rest {
      [v128le(chunk), .. tail] => {
        let eq = @core_simd.i8x16_eq(chunk, nl)
        // 快速路徑：這 16 個位元組完全沒有 '\n' 時直接跳下一組
        if @core_simd.v128_any_true(eq) {
          let mut mask = @core_simd.i8x16_bitmask(eq)
          while mask != 0 {
            // 每次清掉最低位的 1（Brian Kernighan 演算法）
            mask = mask & (mask - 1)
            count += 1
          }
        }
        continue tail
      }
      [b'\n', .. tail] => {
        count += 1
        continue tail
      }
      [_, .. tail] => continue tail
      [] => break count
    }
  }
}

/// 產生約 640 KB 的測試資料（含不滿 16 位元組的尾巴）
fn make_sample() -> Bytes {
  let buf : @buffer.Buffer = Buffer()
  let line = b"hello moonbit simd newline benchmark line!\n"
  for _ in 0..<15000 {
    buf.write_bytesview(line)
  }
  buf.write_bytesview(b"tail\nend")
  buf.contents()
}

test "verify counts match" {
  let sample = make_sample()
  assert_eq(count_newlines_simd(sample), count_newlines_scalar(sample))
}

test (b : @bench.T) {
  let sample = make_sample()
  b.bench(name="scalar_newlines", fn() {
    b.keep(count_newlines_scalar(sample))
  })
  b.bench(name="simd_newlines", fn() {
    b.keep(count_newlines_simd(sample))
  })
}
