// Please define the expected_minutes_in_oven function
pub fn expected_minutes_in_oven() -> Int {
  // --> 40
  40
}
// Please define the remaining_minutes_in_oven function
pub fn remaining_minutes_in_oven(actual_minutes_in_oven: Int) -> Int {
  expected_minutes_in_oven() - actual_minutes_in_oven
}
// Please define the preparation_time_in_minutes function
pub fn preparation_time_in_minutes(total_layers: Int) -> Int {
  2 * total_layers
}
// Please define the total_time_in_minutes function
pub fn total_time_in_minutes(total_layers: Int, current_minutes_in_oven: Int) -> Int {
  preparation_time_in_minutes(total_layers) + current_minutes_in_oven
}
// Please define the alarm function
pub fn alarm() {
  "Ding!"
}