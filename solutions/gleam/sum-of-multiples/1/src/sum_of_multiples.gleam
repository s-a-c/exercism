import exercism/test_runner.{ debug }

import gleam/list
import gleam/int

pub fn sum(factors factors: List(Int), limit limit: Int) -> Int {
  list.range(0, limit - 1)
    |> list.filter(fn(x){
        list.any(factors, fn(y) {
            case y {
              0 -> False
              y -> x % y == 0
            }
          
            })
        })
    |> list.fold(0, fn(a, b) {a + b})
}
