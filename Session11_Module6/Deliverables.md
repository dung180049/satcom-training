### 1. image_processing.m

- Band Separation: Splits the composite RGB image into its foundational spectral channels (Red, Green, and Blue matrices).

- Contrast Enhancement: stretchlim and imadjust stretch the brightness values across the full dynamic range, making faint features and hidden details visible.

- Feature Extraction: A logical mask isolates pixels where the green channel intensity exceeds both red and blue, serving as a basic proxy to highlight vegetation when a true Near-Infrared (NIR) band is unavailable.

### 2. geospatial_map.m

The geospatial map ties the satellite's orbital trajectory to specific real-world coordinates. As a satellite orbits, its ground track sweeps a continuous observation swath across the globe, but the red markers (ground stations) represent the only brief, precise geographic windows where the satellite establishes a line-of-sight link to downlink its collected imagery.

### 4. Reflection

A sun-synchronous orbit is the standard choice for optical Earth observation because it crosses every geographic location at the exact same local solar time on each pass. This geometric consistency ensures that the lighting angles and shadows remain identical day after day, allowing analysts to accurately compare images over months and years without being misled by changing time-of-day illumination.