make_canopy <- function(trees){
  
  crown_metrics(trees, func = .stdtreemetrics, geom = "convex") |> 
    st_transform(7844) 
    
  
  }