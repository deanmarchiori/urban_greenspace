clean_buildings <- function(buildings, polygon) {
  
  is_valid <-  st_is_valid(buildings)
  
  valid_buildings <- buildings[is_valid, ] 
  
  valid_buildings_tr <- sf::st_transform(valid_buildings, st_crs(polygon)) #GDA2020 (EPSG:7844)
  
  buildings_clipped <- st_intersection(valid_buildings_tr, polygon)
  
  return(buildings_clipped)
  
}