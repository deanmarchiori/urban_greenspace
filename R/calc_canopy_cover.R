
calc_canopy_cover <- function(locations, crowns, distance = 300, cover_threshold = 0.30){
  
  buildings_buffered <- locations |> 
    st_buffer(dist = distance) |> 
    mutate(neighbourhood_area = st_area(geometry))
  
  crown_neigh <- crowns |> 
    st_join(buildings_buffered, left = FALSE) |> 
    st_drop_geometry() |> 
    group_by(hash, neighbourhood_area) |> 
    summarise(canopy_area = sum(convhull_area), .groups = 'drop') |> 
    mutate(canopy_cover = as.numeric(canopy_area/neighbourhood_area),
           canopy_cover_threshold = canopy_cover > cover_threshold)
  
  locations |> 
    inner_join(crown_neigh, by = join_by(hash))
  
  
  }

