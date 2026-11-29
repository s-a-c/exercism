import gleam/list

pub fn place_location_to_treasure_location(
  place_location: #(String, Int),
) -> #(Int, String) {
  #(place_location.1, place_location.0)
}

pub fn treasure_location_matches_place_location(
  place_location: #(String, Int),
  treasure_location: #(Int, String),
) -> Bool {
  treasure_location == place_location_to_treasure_location(place_location)
}

pub fn count_place_treasures(
  place: #(String, #(String, Int)),
  treasures: List(#(String, #(Int, String))),
) -> Int {
  list.count(treasures, fn(treasure) {
    treasure_location_matches_place_location(place.1, treasure.1)
  })
}

pub fn special_case_swap_possible(
  found_treasure: #(String, #(Int, String)),
  place: #(String, #(String, Int)),
  desired_treasure: #(String, #(Int, String)),
) -> Bool {
  case found_treasure.0, place.0, desired_treasure.0 {
    "Brass Spyglass", "Abandoned Lighthouse", desired ->
      desired != "Brass Spyglass"
    "Amethyst Octopus", "Stormy Breakwater", desired ->
      list.contains(["Crystal Crab", "Glass Starfish"], desired)
    "Vintage Pirate Hat", "Harbor Managers Office", desired ->
      list.contains(
        ["Model Ship in Large Bottle", "Antique Glass Fishnet Float"],
        desired,
      )
    _, _, _ -> False
  }
}
