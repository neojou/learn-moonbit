///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.

fn main {
  let num_bottles = 5 * 6 * 7 * 8 * 9
  let num_exchange = 5
  println("There are \{num_bottles} water bottles that are initially full of water")
  println("You can exchange \{num_exchange} empty water bottles with one full water bottle")

  match @lib.num_water_bottles(num_bottles, num_exchange) {
    Some(num_drinks) => println("You can drink \{num_drinks} water bottles")
    None => println("You can drink infinite water bottles (or invalid input)")
  }
}
