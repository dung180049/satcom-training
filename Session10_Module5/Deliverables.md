### 1. doppler_scale.m

Running the script yields a LEO orbital speed of approximately 7.59 km/s. The maximum worst-case Doppler shift is ≈303.4 kHz at 12 GHz (Ku-band) and ≈758.5 kHz at 30 GHz (Ka-band up).
Higher frequency bands suffer from larger absolute Doppler shifts because the frequency shift (Δf) is directly proportional to the carrier frequency (f_c), defined by the formula Δf= f_c × (v/c). At higher frequencies (shorter wavelengths), the same physical relative velocity compresses or stretches a much larger number of wave cycles per second, amplifying the absolute frequency error that the receiver must track and correct.

### 2. doppler_pass.m

The resulting curve exhibits a steep "S-shape," swinging rapidly from a high positive frequency offset to a deep negative offset over the course of a few minutes. It crosses exactly zero at the point of closest approach (when the satellite is directly overhead) because at that precise instant, the satellite's motion is purely tangential to the ground station; the relative radial velocity between the transmitter and receiver is zero, meaning no waves are being compressed or stretched

### 3. GEO vs LEO broadband

# GEO High Throughput Satellite:
- Latency: *High ~500 ms* Due to the massive 35,786 km distance, imposing noticeable delay on real-time applications.
- Number of Satellites: *1 to 3 satellites* A single satellite can cover an entire continent, and three can provide near-global coverage.
- Terminal Type: *Fixed parabolic dish* The satellite remains completely stationary relative to the ground, allowing for a cheap, fixed, "point-and-forget" antenna.
- Capacity Source: *Massive Spatial Reuse (One Node)* Derives hundreds of Gbps by projecting dozens/hundreds of narrow spot beams from a single satellite, reusing spectrum heavily across a large footprint.

# LEO Broadband Constellation:
- Latency: *Low (tens of ms)* Due to the low orbital altitude, rivaling terrestrial fiber latency.
- Number of Satellites: *Thousands of satellites* Because LEO satellites fly low and fast, they are only in view for minutes, requiring a massive constellation to ensure continuous handover and coverage.
- Terminal Type: *Steerable antenna* The terminal must electronically steer its beam to track rapidly moving satellites and execute instantaneous handovers without dropping the link.
- Capacity Source: *Distributed Constellation + ISL* Derives capacity from thousands of individual satellites reusing spectrum in smaller local cells, heavily relying on Inter-Satellite Laser Links (ISL) to route traffic globally.

### 4. Reflection

Optical inter-satellite links solve the critical bottleneck of RF spectrum exhaustion and the requirement to route all traffic immediately back down to a local ground gateway. By using lasers instead of radio waves, satellites can transmit data to each other across the vacuum of space at hundreds of gigabits or terabits per second. This matters immensely for LEO mega-constellations because it allows them to form a massive internet backbone in space, routing traffic globally over oceans and remote areas without requiring terrestrial gateway infrastructure directly underneath every satellite.