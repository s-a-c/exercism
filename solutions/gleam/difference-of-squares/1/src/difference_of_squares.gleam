import gleam/int

pub fn square_of_sum(n: Int) -> Int {
  {{n * {n + 1}} / 2} * {{n * {n + 1}} / 2}
}

pub fn sum_of_squares(n: Int) -> Int {
  {n * {n + 1} * {2 * n + 1}} / 6
}

pub fn difference(n: Int) -> Int {
  int.absolute_value(square_of_sum(n) - sum_of_squares(n))
}
