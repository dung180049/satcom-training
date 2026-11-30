1. Where does a High Throughput Satellite's capacity come from, and what is the main challenge in feeding it?
HTS capacity is achieved through extreme spatial frequency reuse, deploying dozens or hundreds of narrow spot beams to reuse the same spectrum over and over. The main challenge is the feeder link: providing enough gateway spectrum to backhaul all that aggregated user capacity to the internet, which forces operators to use higher Q/V bands and build multiple geographically separated gateway stations.

2. Give three reasons a LEO broadband constellation needs thousands of satellites and steerable terminals.
Because the orbit is so low, each satellite's coverage footprint is small and it passes over a user in just a few minutes, requiring thousands of satellites to ensure at least one is always overhead.
Because satellites continuously rise and set, the network requires constant, seamless handovers.
Terminals must be steerable to dynamically track the fast-moving satellites across the sky and switch to the next one instantly.

3. What is a Non-Terrestrial Network, and name two challenges of extending 5G to satellites.
A Non-Terrestrial Network (NTN) integrates satellites directly into the standard 5G ecosystem, allowing standard devices to connect via space. Two major challenges are large propagation delay (which breaks the strict timing assumptions of terrestrial 5G) and massive Doppler shifts (caused by fast-moving LEO satellites that drastically alter the carrier frequency).

4. Why does Doppler shift grow with carrier frequency?
Doppler shift is defined by Δf = f_c x (v/c). Because the shift is directly proportional to the carrier frequency (f_c), operating at higher bands (like Ka-band) means more wave cycles are compressed per second for the exact same physical velocity, resulting in a much larger absolute frequency error in kHz.

5. During a LEO pass, when is the Doppler shift zero, and why?
The Doppler shift is exactly zero when the satellite reaches the point of closest approach (directly overhead). At this instant, the satellite is moving purely tangentially relative to the observer; its relative radial velocity (the speed moving directly toward or away from the ground station) is zero, so the waves are neither compressed nor stretched.

6. Why does a GEO satellite impose almost no Doppler shift?
A GEO satellite orbits the Earth at the exact same angular velocity that the Earth rotates, so it remains essentially stationary in the sky relative to a fixed ground station. With near-zero relative motion toward or away from the receiver, there is no Doppler shift.

7. Name one emerging technology and the single biggest advantage it offers.
Flexible and software-defined payloads. The biggest advantage is that beams, power allocation, and frequency plans can be reprogrammed in-orbit via software to adapt dynamically to shifting geographic demand, rather than being permanently locked into the hardware configuration set at launch.