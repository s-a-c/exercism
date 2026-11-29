import gleam/list
import gleam/string

pub fn is_paired(value: String) -> Bool {
  let new_value = value
                  |> string.to_graphemes
                  |> list.filter(fn(c) {
                        "{}[]()" 
                        |> string.contains(c)
                      })
        |> string.join("")
        |> string.replace("()", "")
        |> string.replace("{}", "")
        |> string.replace("[]", "")

  case string.length(new_value) < string.length(value) {
    True -> is_paired(new_value)
    False -> string.length(new_value) == 0
  }
}
