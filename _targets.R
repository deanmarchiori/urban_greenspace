library(targets)
targets::tar_source()

list(
  tar_target(suburbs_file, here("data", "SAL_2021_AUST_GDA2020.shp"), format = "file"),
  tar_target(suburbs, read_sf(suburbs_file)),
  tar_target(selected_suburb, clean_suburb(polygon = suburbs, suburb = "Mount Ousley")),
  
  tar_target(buildings_file, here("data", "buildings.geojson"), format = "file"),
  tar_target(buildings_aust_raw, read_sf(buildings_file)),
  tar_target(buildings_suburb, clean_buildings(buildings = buildings_aust_raw, polygon = selected_suburb)),

  tar_target(laz_file, here("data", "Wollongong201304-LID1-C3-AHD_3046190_56_0002_0002.laz"),  format = "file"),
  tar_target(lidar_raw, readLAS(laz_file)),
  tar_target(lidar, clean_lidar(raw_lidar = lidar_raw, polygon = selected_suburb)),
  tar_target(trees, segment_trees(lidar, li2012(hmin = 10))),
  tar_target(crowns, make_canopy(trees)),
  
  tar_target(greenspace_file, here("data", "greenspace.geojson"), format = "file"),
  tar_target(greenspace_raw, read_sf(greenspace_file)),
  tar_target(greenspace, clean_greenspace(greenspace_raw, polygon = selected_suburb)),
  
  tar_target(tree_proximity, calc_tree_proximity(locations = buildings_suburb, crowns = crowns, distance = 50, count_threshold = 3)),
  tar_target(greenspace_proximity, calc_greenspace_proximity(buildings_suburb, greenspace, distance = 300)),
  tar_target(canopy_cover, calc_canopy_cover(locations = buildings_suburb, crowns = crowns, distance = 300, cover_threshold = 0.3)),
  tar_target(metrics, calc_final_metrics(buildings = buildings_suburb, tree_proximity, greenspace_proximity, canopy_cover))
  
  )
