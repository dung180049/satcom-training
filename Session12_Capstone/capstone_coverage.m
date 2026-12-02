% 1. Define 24-Hour Simulation Window
startTime = datetime(2026, 10, 1, 0, 0, 0);
stopTime  = startTime + hours(24);
sampleTime = 60; % 60-second steps
sc = satelliteScenario(startTime, stopTime, sampleTime);

% 2. Sat-1 Orbital Parameters (550 km Sun-Synchronous Orbit)
% SSO inclination at 550 km is approx 97.6 degrees
semiMajorAxis = 6371e3 + 550e3;
eccentricity = 0;
inclination = 97.6;
raan = 0;
argPeriapsis = 0;
trueAnomaly = 0;

sat = satellite(sc, semiMajorAxis, eccentricity, inclination, ...
                raan, argPeriapsis, trueAnomaly, ...
                "Name", "Sat-1 (EO Maritime)");

% 3. Ground Segment (Hanoi Gateway)
gs = groundStation(sc, 21.03, 105.85, ...
                   "Name", "Hanoi Gateway", ...
                   "MinElevationAngle", 10);

% 4. Compute Access and Coverage Percentage
ac = access(sat, gs);
intervals = accessIntervals(ac);
disp('Daily Pass Windows for Sat-1 over Hanoi:');
disp(intervals);

[status, t] = accessStatus(ac);
cov_pct = 100 * mean(status);

fprintf('Coverage over target (24h): %.2f%%\n', cov_pct);
fprintf('Total daily downlink window: %.1f minutes\n', (cov_pct/100) * 24 * 60);

% 5. Visualize
v = satelliteScenarioViewer(sc);
play(sc);