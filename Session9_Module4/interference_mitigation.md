### Co-channel (CCI)
- Origin: Another signal on the exact same frequency, such as a reuse beam or a distant satellite sharing the band.
- Mitigation Strategy: Spatial separation: Spacing beams far enough apart so they do not overlap geographically.

### Adjacent satellite (ASI)
- Origin: A neighboring satellite located in a nearby orbital slot transmitting on the same frequency toward the same Earth region.
- Mitigation Strategy: Good antenna design and sidelobe control: Using a large ground antenna with a tight beam to reject the neighbor's signal.

### Adjacent channel (ACI)
- Origin: Power spillover from a signal operating in the neighboring frequency channel.
- Mitigation Strategy: Sharp filtering: Using high-quality band-pass filters to cut off out-of-band emissions.

### Cross-polarization (XPI)
- Origin: RF leakage between the horizontal/vertical or left/right circular polarizations used for frequency reuse.
- Mitigation Strategy: Polarization isolation: Ensuring precise antenna alignment and using 4-color reuse patterns. 

### Intermodulation
- Origin: Nonlinear mixing products generated when a High Power Amplifier (HPA) is driven too hard into saturation.
- Mitigation Strategy: Amplifier backoff: Operating the amplifier a few dB below its maximum saturation point to keep it linear.


### 4. Reflection, tying back to Session 6: explain why GEO satellites are spaced about 2 degrees apart, and how a ground station's dish size and sidelobes decide whether that spacing is enough

Geostationary satellites are placed approximately 2 degrees apart along the orbital arc to limit Adjacent Satellite Interference (ASI) while maximizing the number of satellites that can share the equator. Whether this 2-degree spacing is wide enough to prevent interference depends entirely on the size and quality of the ground station's antenna. As established in Session 6, a larger dish produces a much narrower main beam and deeply suppressed sidelobes. Because of this sharp directivity, a large antenna focuses exclusively on its target satellite and naturally rejects signals originating 2 degrees away. Conversely, a small dish has a wide beam that will simultaneously capture signals from both the target and the adjacent neighbor, causing severe ASI.