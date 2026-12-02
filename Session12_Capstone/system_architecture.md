### Top-Level Architecture Decisions
- Orbit: Sun-Synchronous Orbit (LEO, 550 km, 97.6 deg inclination).
    - Justification: Driven by the EO sensor requirement; an SSO crosses the equator at the same local solar time every orbit, providing consistent illumination and shadows for optical maritime imagery, while the 550 km altitude balances high spatial resolution with manageable aerodynamic drag.

- Frequency band: Ka-band (26 GHz for Earth Exploration Satellite Service).
    - Justification: Driven by the 300 Mbps data rate requirement; Ka-band offers the wide spectrum bandwidth needed for massive data dumps, utilizing DVB-S2 Adaptive Coding and Modulation (ACM) to combat rain fade.

- Multiple access: Single continuous carrier (DVB-S2).
    - Justification: Driven by the single-satellite-to-gateway topology; the satellite dumps data over a dedicated point-to-point link during the pass without needing to multiplex with other transmitting users.

- Network topology: Star (Satellite-to-Gateway).
    - Justification: Driven by the store-and-forward EO architecture; Sat-1 acts as the sole data source routing directly to the central ground processing hub.

- Space segment: Store-and-forward mass memory payload with a steerable high-gain Ka-band horn/dish.
    - Justification: Driven by the intermittent coverage of LEO; imagery must be stored onboard globally and dumped at extreme speeds when the gateway comes into view.

- Ground segment: 3.8 m steerable tracking parabolic dish.

    - Justification: Driven by the LEO orbit and high data rate; requires precise mechanical tracking to follow the fast-moving satellite and a massive G/T ratio to close the 300 Mbps Ka-band link.

### System Block Diagram

[ SPACE SEGMENT: Sat-1 (550 km SSO) ]
  (Sensors) -> [Solid-State Mass Memory] -> [DVB-S2 Modulator] -> [Ka-band HPA] -> [Steerable Tx Antenna]
                                                                                            |
                                                                                  [Ka-band RF Downlink]
                                                                                  (300 Mbps continuous)
                                                                                            |
[ GROUND SEGMENT: Hanoi Gateway ]                                                           V
  (Data Center) <- [IP Router] <- [DVB-S2 Demodulator] <- [Downconverter (LNB)] <- [3.8m Tracking Rx Dish]