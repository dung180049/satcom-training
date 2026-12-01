1. What is the difference between a passive and an active remote sensing sensor? Give an example of each.
Passive sensors collect existing energy, such as sunlight reflected off the Earth or heat emitted from the surface (e.g., optical/multispectral imagers, thermal infrared). Active sensors send out their own energy bursts and measure what reflects back (e.g., Radar/SAR or lidar).   

2. Name the four kinds of resolution and say what each one measures.
Spatial: How small a physical detail the sensor can see.
Spectral: How many color bands it captures and how finely they are separated.
Temporal: How often the satellite revisits the same location.
Radiometric: How finely the sensor distinguishes different brightness levels.   

3. Why is a sun-synchronous orbit preferred for optical Earth observation?
It crosses locations at the same local solar time on each pass, which keeps lighting and shadows consistent so images can be reliably compared over long periods of time.

4. Explain in plain words why downlinking Earth observation data is a difficult communication problem.
Modern imagers generate massive volumes of data (many gigabytes), but a low-flying satellite only has a few brief minutes of line-of-sight contact with a ground station to transmit it. Squeezing massive data files through a tiny time window requires incredibly high data rates, putting severe strain on the link budget's power and margin.

5. What does a data relay satellite do, and which earlier technologies does it rely on?
A data relay satellite sits high in Geostationary Orbit (GEO) to keep low-flying LEO observation satellites in continuous view, instantly passing their collected data down to the ground to bypass short pass windows. It relies heavily on inter-satellite links, which are increasingly optical/laser based.

6. Write the NDVI formula and say what high and low values indicate.
NDVI= (NIR-Red) / (NIR+Red)
​High values (near +1) indicate dense, healthy vegetation, while low or negative values indicate bare soil, water, or built-up urban areas. 

7. Why must a satellite image be georeferenced before it is truly useful?
A satellite image is just a grid of pixels until it is georeferenced—meaning each pixel is permanently tied to a real-world latitude and longitude. Only then can it be correctly placed on a map and accurately combined or compared with other geographic data.