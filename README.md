# How green is my suburb?

Access to trees, vegetation and green space in the places we live and work have many benefits, from improving mood and stress levels to supporting biodiversity, recreation and livability.

![](docs/rule.jpg)

The 3-30-300 rule[^1] is an urban planning and design guideline developed by Dr. Cecil Konijnendijk, a researcher in urban forestry and green space management. It provides a simple framework for ensuring that urban residents have meaningful access to nature where they live and work.

[^1]: Konijnendijk CC. Evidence-based guidelines for greener, healthier, more resilient neighbourhoods: Introducing the 3-30-300 rule. J For Res (Harbin). 2023;34(3):821-830. doi: 10.1007/s11676-022-01523-z. Epub 2022 Aug 26. PMID: 36042873; PMCID: PMC9415244.

-   **3 trees visible**: Everyone should be able to see at least three trees from their home, workplace, or school window.\
-   **30% tree canopy cover in the neighborhood:** Each neighborhood should have at least 30% tree canopy cover.\
-   **300 meters to the nearest green space**: Everyone should live within 300 meters (about a 5-minute walk) of a public green space.

## Analysis

This repository stored the source code and documentation used to assess compliance with the 3-30-300 rule in a local suburb.

The analysis was completed in the `R` programming language, using the `{targets}` framework.

The data used for this analysis are not stored in this repository, given their size. The data were taken from a variety of open sources, licenced under Creative Commons. For more info see `./data/README.md`.

## Data

### Suburb Spatial Data

A suburb was selected for the analysis, with the geospatial boundary downloaded from the *Australian Bureau of Statistics - Suburbs and Localities - 2021 - Shapefile*.

![](docs/suburb.png)

### Building Locations

To obtain the location of each home, workplace or school I downloaded a [building footprint spatial dataset](https://github.com/microsoft/AustraliaBuildingFootprints) from Microsoft. It required a bit of cleaning and intersecting with our suburb polygon.

![](docs/buildings.png)

### Tree Data

To derive tree canopy data, I decided to download freely available LiDAR data from the [Elvis portal](https://elevation.fsdf.org.au/) for my area.

The raw LiDAR was processed slightly to normalize the height and clip to a buffer of 300m from the suburb boundary. Only vegetation returns were kept and some outliers were removed.

An individual tree segmentation algorithm by Li et al.(2012)[^2] was performed as implemented in the `{lidR}`[^3] R package.

[^2]: Li, W., Guo, Q., Jakubowski, M. K., & Kelly, M. (2012). A new method for segmenting individual trees from the lidar point cloud. Photogrammetric Engineering & Remote Sensing, 78(1), 75-84.

[^3]: Roussel, J.R., Auty, D., Coops, N. C., Tompalski, P., Goodbody, T. R. H., Sánchez Meador, A., Bourdon, J.F., De Boissieu, F., Achim, A. (2020). lidR : An R package for analysis of Airborne Laser Scanning (ALS) data. Remote Sensing of Environment, 251 (August), 112061. <doi:10.1016/j.rse.2020.112061>.

![](docs/lidar.png)

These trees can be segmented and turned into polygons using a convex hull algorithm for each identified canopy.

![](docs/trees.png)

### Greenspaces

Next, areas of green space were extracted as a `.geojson` from Open Street Map using the [Overpass Turbo](https://overpass-turbo.eu/) system. The query used is available in `./data/README.md`.

![](docs/greenspace.png)

## Metric Calculation

We need to calculate three metrics for the 3-30-300 rule

**1. Everyone should be able to see at least three trees from their home, workplace, or school window:** I don't really know what people can or can't see, but I can approximate this by counting if there are three trees within 50m of each building.

![](docs/buffer.png)

**2. Each neighborhood should have at least 30% tree canopy cover:** I have interpreted the word neighbourhood here as a 300m buffer around each building. By calculated the area of the convex hulls that approximate each canopy we can derive a crude measure of tree canopy cover.

**3. Everyone should live within 300 meters (about a 5-minute walk) of a public green space:** Similar to tree proximity, I can do the same for green space areas by measuring the distance from every building footprint to the nearest quality green space.

## Results

Combining these aspects into a table we get:

| Metric                 | Prop. Satisfied |
|:-----------------------|----------------:|
| tree_count             |            0.96 |
| greenspace_count       |            0.97 |
| canopy_cover_threshold |            0.60 |
| all_rules_met          |            0.57 |