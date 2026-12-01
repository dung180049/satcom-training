### 1. Data Rate Calculation
- Total Data: 5 GB = 40 Gb = 40,000 Mb
- Time Window: 8 minutes 480 s
--> Average Required Data Rate: 40,000 / 480 = 83.33 Mbps

### 2. Why This is a Hard Link to Close (Session 5 Context)
In a link budget, the received energy per bit (E_b/N_0) is inversely proportional to the bit rate (R_b). Pushing an extremely high data rate of 83.33 Mbps means the energy is spread incredibly thin across millions of very short bits. To maintain the required E_b/N_0 at such high speeds without dropping the connection, the system must compensate with massive brute force: it requires a very high transmit EIRP from the small LEO satellite and a massive, highly sensitive ground station antenna (G/T) to catch the data before the 8-minute pass expires.