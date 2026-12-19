///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.

let x : Ref[Int] = { val: 0 }
let lang = "MoonBit"

fn init {
  x.val += 1
  println("init: x= \{x.val}")
}

fn print_hello1() -> Unit {
  let raw =
    #| Hello
    #| ---
    #| \{lang}
    #| ---

  x.val += 1
  println("\{raw} x = \{x.val}")
}

fn print_hello2() -> Unit {
  let raw =
    $| Hello
    $| ---
    $| \{lang}
    $| ---

  x.val += 1
  println("\{raw} x = \{x.val}")
}


fn main {
  print_hello1()
  print_hello2()
}

