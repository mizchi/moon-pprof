///|
/// PlainDateTime::from_str parsing throughput.

///|
fn main {
  // ISO 8601 like; the format moonbitlang/x/time accepts.
  let sample = "2024-05-23T14:37:12.123456789"
  let n = 200000
  let mut ok = 0
  for _ in 0..<n {
    try {
      @time.PlainDateTime::from_str(sample) |> ignore
      ok = ok + 1
    } catch {
      _ => ()
    }
  }
  println("ok=\{ok} iters=\{n}")
}
