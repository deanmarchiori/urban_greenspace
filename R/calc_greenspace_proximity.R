calc_greenspace_proximity <- function(locations, greenspace, distance = 300){
  
  greenspace_proximity <- st_is_within_distance(x = locations, y = greenspace, dist = distance, sparse = F)
  
  locations |> 
    mutate(greenspace_count = rowSums(greenspace_proximity) > 0)
  
  }