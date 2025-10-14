calc_final_metrics <- function(buildings, tree_proximity, greenspace_proximity, canopy_cover){
  
  dat <- buildings |> 
    select(hash)
  
  x <- tree_proximity |> 
    st_drop_geometry() |> 
    select(hash, tree_count)
  
  y <- greenspace_proximity |>
    st_drop_geometry() |> 
    select(hash, greenspace_count)
  
  z <- canopy_cover |> 
    st_drop_geometry() |> 
    select(hash, canopy_cover_threshold)
  
  dat |> 
    left_join(x, by = join_by(hash)) |> 
    left_join(y, by = join_by(hash)) |> 
    left_join(z, by = join_by(hash)) |> 
    mutate(score = tree_count + greenspace_count + canopy_cover_threshold) 
  
  }
