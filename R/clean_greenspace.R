clean_greenspace <- function(greenspace_raw, polygon){
  
  extended_poly <- polygon |> 
    st_buffer(dist = 300)
  
  clipped_greenspace <- greenspace_raw |> 
    st_transform(st_crs(polygon)) |> 
    select(id) |> 
    st_intersection(extended_poly)
  
  return(clipped_greenspace)
}