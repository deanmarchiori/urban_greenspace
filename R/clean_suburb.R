clean_suburb <- function(polygon, suburb = "Mount Ousley"){
  
  polygon |> 
    filter(SAL_NAME21 == suburb) |> 
    select(SAL_CODE21, SAL_NAME21)
  
  }