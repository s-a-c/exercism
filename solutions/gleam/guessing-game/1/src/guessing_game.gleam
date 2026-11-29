import gleam/int

pub fn reply(guess: Int) -> String {
  let x = 42
  let x_floor = x - 1
  let x_ceiling = x + 1
  case guess {
    i if i == x -> "Correct"
    j if j > x_ceiling -> "Too high"
    k if k < x_floor -> "Too low"
    _ -> "So close"
  }
}
