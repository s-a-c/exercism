import gleam/string

pub fn hey(remark: String) -> String {
  let remark = string.trim(remark)
  let is_question = string.ends_with(remark, "?")
  let is_yelling = string.uppercase(remark) == remark && string.lowercase(remark) != remark
  let is_silence = string.is_empty(remark) 
  case is_question, is_yelling, is_silence {
    _, _, True    -> "Fine. Be that way!"
    True, True, _ -> "Calm down, I know what I'm doing!"
    True, _, _    -> "Sure."
    _, True, _    -> "Whoa, chill out!"
    _, _, _       -> "Whatever."
  }
}
