# Data README  

## Suburbs Data

Attribute | Value  
---------|------------------------
**File** | Suburbs and Localities - 2021 - Shapefile 
**Tag** | SAL_2021_AUST_GDA2020.shp 
**Location**| https://www.abs.gov.au/statistics/standards/australian-statistical-geography-standard-asgs-edition-3/jul2021-jun2026/access-and-downloads/digital-boundary-files 
**Download Link** | https://www.abs.gov.au/statistics/standards/australian-statistical-geography-standard-asgs-edition-3/jul2021-jun2026/access-and-downloads/digital-boundary-files/SAL_2021_AUST_GDA2020_SHP.zip 
**Licence** | [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/deed.en)

## Building Footprints  

Attribute | Value  
---------|------------------------
**File** | AustraliaBuildingFootprints 
**Tag** | buildings.geojson
**Location**| https://github.com/microsoft/AustraliaBuildingFootprints
**Download Link** | https://batch.openaddresses.io/data/2737/history
**Licence** | [Open Data Commons Open Database License (ODbL)](https://opendatacommons.org/licenses/odbl/)

## LiDAR Data  

Attribute | Value  
---------|------------------------
**File** | Wollongong 2013-04-23 2kmx2km Point Cloud Metadata 
**Tag** | Wollongong201304-LID1-C3-AHD_3046190_56_0002_0002.laz
**Location**| https://elevation.fsdf.org.au/
**Download Link** | https://elevation.fsdf.org.au/
**Licence** | Creative Commons Attribution 3.0 Australia Licence

## Greenspace Data 

Attribute | Value  
---------|------------------------
**Tag** | greenspace.geojson
**Location**| https://overpass-turbo.eu/
**Licence** | Data © OpenStreetMap. OpenStreetMap is open data, licensed under the [Open Data Commons Open Database License (ODbL)](https://opendatacommons.org/licenses/odbl/) by the OpenStreetMap Foundation (OSMF).

Query Used: 

```
[out:json][timeout:25];
// Gather results
(
  // Parks
  node["leisure"="park"]({{bbox}});
  way["leisure"="park"]({{bbox}});
  relation["leisure"="park"]({{bbox}});
  
  // Gardens
  node["leisure"="garden"]({{bbox}});
  way["leisure"="garden"]({{bbox}});
  relation["leisure"="garden"]({{bbox}});
  
  // Grassland, meadows
  node["landuse"="grass"]({{bbox}});
  way["landuse"="grass"]({{bbox}});
  relation["landuse"="grass"]({{bbox}});
  
  node["landuse"="meadow"]({{bbox}});
  way["landuse"="meadow"]({{bbox}});
  relation["landuse"="meadow"]({{bbox}});
  
  node["natural"="grassland"]({{bbox}});
  way["natural"="grassland"]({{bbox}});
  relation["natural"="grassland"]({{bbox}});
  
  // Recreation grounds
  node["landuse"="recreation_ground"]({{bbox}});
  way["landuse"="recreation_ground"]({{bbox}});
  relation["landuse"="recreation_ground"]({{bbox}});

);

// Print results
out body;
>;
out skel qt;


```