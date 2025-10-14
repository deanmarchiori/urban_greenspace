clean_lidar <- function(raw_lidar, polygon){
  
  bbox <- polygon |> 
    st_buffer(dist = 300) |> 
    sf::st_bbox() |> 
    st_transform(st_crs(raw_lidar))
  
  raw_lidar |> 
    clip_rectangle(bbox[1] , bbox[2] , bbox[3] , bbox[4]) |> 
    filter_poi(Classification == 2 | Classification == 4 | Classification == 5) |> # ground, medium and tall veg
    filter_poi(Z < 200) |> # weird return
    normalize_height(algorithm = knnidw())
  
}