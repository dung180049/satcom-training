### 1. Single Satellite (Session 4) vs. Walker-Delta Constellation (Session 8)

|            Configuration           |Orbital Planes|Total Satellites|Coverage % over Hanoi (`Min_e = 10°`)|
|**Session 4: Single LEO Satellite** |      1       |       1        |               **0.0%**              |
|**Session 8: Reduced Constellation**|      6       |       6        |               **11.4%**             |
|**Session 8: Baseline Walker-Delta**|      6       |       24       |               **39.9%**             |
|**Session 8: Dense Walker-Delta**   |      6       |       38       |               **72.6%**             |


### Deliverables 2. Why Adding Both Satellites and Orbital Planes Fixes the Coverage Problem

In Session 4, a single LEO satellite yielded 0% coverage over the 3-hour window because of two compounding physical constraints:
1. *Along-Track Scarcity (Solved by adding satellites per plane):* A single LEO satellite at 620 km altitude moves at 7.5 km/s, completing an orbit in 97 minutes while only remaining above Hanoi's local horizon for 8 to 12 minutes at a time. For the remaining 85 minutes of its orbit, it is on the other side of the globe. Placing multiple satellites spaced evenly along the same orbital track ensures that as soon as one satellite dips below the horizon, the next satellite in that plane is already approaching to take over via handover.
2. *Cross-Track Earth Rotation (Solved by adding separate orbital planes):* An orbital plane stays roughly fixed in inertial space while the Earth rotates eastward underneath it at 15 per hour. Even if 100 satellites are placed into a single orbital plane, Hanoi would rotate away from that track within an hour, leaving the city with zero coverage for most of the day. Distributing satellites across **multiple orbital planes (p = 6) spaced 360 / 6 = 60 deg apart in RAAN** creates a global cage of orbital tracks around the Earth. As Hanoi rotates eastward out from under one orbital plane, it immediately rotates directly underneath the next plane.

### Deliverables 3. Topology note

For a retail company connecting 200 remote shops to a single central headquarters over a Geostationary (GEO) satellite, a **Star topology** is the clear engineering and economic choice over a Mesh topology:

1. *Traffic Pattern Alignment:* In a retail chain, nearly all data traffic (point-of-sale transactions, inventory updates, ERP synchronization, credit card authorizations) flows between individual remote branches and the central corporate headquarters—not directly from Shop A to Shop B. A Star network mirrors this exact hub-and-spoke traffic flow in a single satellite hop, with a one-way propagation latency of ~ 240 – 270 ms.
2. *Hardware Cost & Link Budget Asymmetric Advantage:* A Star topology places a huge, expensive, high-gain dish and high-power HPA at the central HQ Hub. Because the HQ Hub has a massive G/T and EIRP, the 200 remote shops can use cheap, compact, low-power terminals (e.g., 0.75 to 1.2 m dishes with small 2–5 W BUCs). In a Mesh network, every shop would need a larger dish and higher transmit power to close links directly with other small shop dishes, multiplying deployment costs across all 200 sites.
3. *Why the Double-Hop Issue Does Not Hurt Here:* The main drawback of a GEO Star network is that direct remote-to-remote communication requires a double hop (Shop A -> Satellite -> HQ Hub -> Satellite -> Shop B), which doubles the one-way propagation delay to roughly half a second (500 ms) each way (1 second round-trip). While a 500 ms one-way delay is annoying for real-time voice calls between two branch stores, retail shops rarely need direct peer-to-peer communication; almost 100% of their operational traffic terminates at HQ, experiencing only a single hop.

### Deliverable 4: Multiple Access Note

For a network with many small terminals sending short bursts of data at unpredictable times, **MF-TDMA with Demand Assignment (DAMA)** is the optimal multiple access scheme:

1. *Why Fixed FDMA or Fixed TDMA Wastes Capacity:* If you assign each of the hundreds of small terminals a dedicated frequency channel (FDMA) or a permanently reserved periodic time slot (fixed TDMA), that spectrum sits completely idle 95%+ of the time while the terminal has nothing to send. Meanwhile, terminals that suddenly need to transmit a burst cannot use their idle neighbors' capacity.
2. *Efficiency of Statistical Multiplexing (DAMA):* Under DAMA / MF-TDMA, the central hub dynamically allocates short time-frequency slots out of a shared pool **only when a terminal actually requests capacity** (or via slotted Aloha/random access for tiny bursts, followed by assigned TDMA bursts). Hundreds of low-duty-cycle terminals can share a tiny fraction of a transponder without wasting bandwidth.
3. *Power Amplifier Advantage over Pure FDMA:* Because terminals transmit sequentially in time slots rather than stacking hundreds of continuous narrowband carriers simultaneously through the terminal's amplifier (and reducing total simultaneous carriers on the satellite transponder), the system avoids severe intermodulation distortion and allows amplifiers to operate with less Output Back-Off (OBO), preserving precious link margin.