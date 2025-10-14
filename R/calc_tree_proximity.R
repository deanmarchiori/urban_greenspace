calc_tree_proximity <- function(locations, crowns, distance = 50, count_threshold = 3){
  
  tree_proximity <- st_is_within_distance(x = locations, y = crowns, dist = distance, sparse = F)

  locations |> 
    mutate(tree_count = rowSums(tree_proximity) > count_threshold)
  
}