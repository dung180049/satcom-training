1. In a star network on a GEO satellite, why does remote to remote traffic suffer a double hop, and roughly how much delay does that add?

In a Star topology, small remote terminals cannot communicate directly with one another because their small antennas and low transmit powers are sized only to close a link with the large, high-gain central hub. Consequently, traffic from Remote A to Remote B must travel up to the GEO satellite and down to the central Hub first (Hop 1), then be routed back up to the GEO satellite and down to Remote B (Hop 2). Travelling between Earth and GEO altitude (∼35,786 km) four times instead of twice results in a one-way latency of roughly 0.5 seconds  each way, or about 1 second round-trip.   

2. What problem do inter-satellite links solve in a LEO constellation?

Without Inter-Satellite Links (ISLs), a LEO satellite can only relay data if both the user terminal and a ground gateway station are simultaneously within its relatively small ground footprint ("bent-pipe" constraint). Over oceans, poles, or remote regions without nearby ground gateways, coverage fails. Optical/laser ISLs allow satellites to route packets directly from satellite to satellite across space, carrying traffic around the globe and downlinking it directly to a gateway near the final destination without needing local ground stations along the path.   

3. In the Walker notation i: t/p/f, what does each of the four quantities mean?

i (Inclination): The orbital inclination angle (in degrees) common to all satellites in the constellation, which dictates the latitude band covered.   

t (Total satellites): The total number of satellites in the entire constellation.   

p (Planes): The number of equally spaced orbital planes (meaning each plane contains t/p equally spaced satellites).   

f (Phasing factor): An integer between 0 and p − 1 that specifies the relative angular offset (in units of 
360 deg / t) between satellites in adjacent orbital planes to stagger coverage evenly.   

4. Why does continuous coverage of a region require both enough satellites and enough separate orbital planes, not just more satellites in one plane?

An orbital plane remains essentially fixed in inertial space while the Earth rotates eastward beneath it. If all satellites are placed into a single orbital plane, they form a continuous "ring" along one track, providing continuous coverage only while the ground location happens to sit directly underneath that ring. Within a short time, Earth's rotation carries the location eastward out of the plane's field of view, leaving with zero coverage for hours. Multiple satellites per plane is needed to eliminate gaps along the orbital track, and multiple separate orbital planes spaced around the globe so that as city rotates away from one plane, it immediately rotates underneath the next.   

5. Explain FDMA, TDMA, and CDMA in one sentence each.

FDMA (Frequency Division Multiple Access): Divides the transponder bandwidth into distinct frequency sub-channels so each user transmits continuously on their own dedicated frequency slice.   

TDMA (Time Division Multiple Access): Allows all users to share the entire transponder frequency band by taking turns transmitting short bursts in their own non-overlapping time slots.   

CDMA (Code Division Multiple Access): Allows all users to transmit simultaneously across the exact same frequency band by encoding each user's signal with a unique orthogonal/pseudo-random spreading code that the receiver uses to separate them.   

6. Why can a TDMA system run its satellite amplifier closer to full power than an FDMA system can?

In FDMA, many independent carriers pass through the transponder's High Power Amplifier (HPA) at the exact same time; if the HPA operates near saturation, its non-linearity mixes these multiple carriers together to create severe intermodulation distortion (IMD), forcing engineers to apply large output back-off (OBO). In TDMA, only one carrier is present in the amplifier at any given instant in time, eliminating multi-carrier intermodulation products and allowing the HPA to run much closer to saturation (full power).   

7. Tie it to Session 4: in plain words, what did adding a constellation change about the access windows you measured, and why?

In Session 4, a single LEO satellite produced zero access windows over a 3-hour span because it zipped across the sky in minutes and the Earth rotated Hanoi away from its lone orbital plane. Adding a 24-satellite, 6-plane Walker constellation replaced that emptiness with dozens of overlapping access windows covering Hanoi roughly 40% to 80%+ of the time (and 100% with 48 satellites), because distributing satellites across multiple staggered planes guarantees that as one satellite sets below Hanoi's horizon, another satellite in the same or an adjacent plane is already rising to take over.