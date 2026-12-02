Mission Statement: Sat-1 Earth Observation Data Downlink
The mission is to design a high-capacity Earth Observation (EO) data downlink for the Sat-1 satellite, dedicated to operational maritime surveillance and national sovereignty protection. The system must reliably transmit massive volumes of high-resolution synthetic aperture radar (SAR) and optical imagery generated in orbit to ground gateway stations. By leveraging ECSS guidelines and ETSI DVB-S2 standards, the communication system will ensure minimal latency between global image capture and ground-level intelligence processing

Mission Requirements
- Service type: High-rate Earth Observation imagery and telemetry downlink (Store-and-Forward).	The communication subsystem exists purely to offload collected sensor data to the ground for processing.
- Coverage area: Global sensor coverage, downlinking to a specific regional ground station (Hanoi).	The satellite must image the globe but can only dump data when passing directly over the designated ground station.
- Number of terminals: 1 LEO satellite (Sat-1) to 1 main Gateway Ground Station.	The network is a dedicated point-to-point architecture during brief pass windows.
Per-user data rate: Minimum 300 Mbps continuous downlink during contact.	High-resolution SAR and optical imagery create massive file sizes that must be dumped quickly.
Aggregate capacity: Approximately 200 GB of sensor data downlinked per day.	Dictates the onboard solid-state mass memory sizing and the required link throughput.
Availability target: 99.5% link availability during pass windows.	Weather (rain fade) cannot be allowed to sever the data dump; requires Adaptive Coding and Modulation (ACM).
Latency target	Complete sensor data dump within a 5 to 8 minute ground station pass.	The LEO footprint is small; the satellite is only in view for a few minutes before dropping below the horizon.
Key constraints: ECSS-compliant verification, ETSI DVB-S2 standards (EN 302 307 V1.2.1), Ka-band licensed spectrum.	Ensures interoperability with standard ground station modems and provides the wide bandwidth necessary for hundreds of Mbps.