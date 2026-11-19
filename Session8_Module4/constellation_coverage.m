startTime = datetime(2026, 9, 8, 12, 0, 0);
stopTime  = startTime + hours(6);
sampleTime = 60;

radius      = 7000e3; % ~622 km altitude
inclination = 55;     % degrees
numPlanes   = 6;      % equally spaced orbital planes
phasing     = 1;      % phasing parameter
minElevDeg  = 10;     % explicit minimum elevation angle (degrees)

sc_base = satelliteScenario(startTime, stopTime, sampleTime);
sats_base = walkerDelta(sc_base, radius, inclination, 24, numPlanes, phasing, ...
                        "Name", "WalkerSat");
gs_base = groundStation(sc_base, 21.03, 105.85, "Name", "Hanoi", ...
                        "MinElevationAngle", minElevDeg);

ac_base = access(sats_base, gs_base);
intervals = accessIntervals(ac_base);
disp(head(intervals, 10));

[status_base, ~] = accessStatus(ac_base);
cov_base = 100 * mean(any(status_base, 1));
fprintf('Primary (24 sats, 6 planes, MinElevationAngle = %d deg): %.1f%%\n\n', ...
        minElevDeg, cov_base);

v = satelliteScenarioViewer(sc_base);
play(sc_base);


fprintf('=========================================================================\n');
fprintf('%-12s | %-14s | %-18s | %-18s\n', ...
        'Total Sats', 'Sats / Plane', 'MinElevationAngle', 'Coverage over Hanoi');
fprintf('=========================================================================\n');

for idx = 1:numel(satCounts)
    nSats = satCounts(idx);
    satsPerPlane = nSats / numPlanes;
    
    sc_sweep = satelliteScenario(startTime, stopTime, sampleTime);
    sats_sweep = walkerDelta(sc_sweep, radius, inclination, nSats, numPlanes, phasing, ...
                             "Name", "WalkerSat");
    gs_sweep = groundStation(sc_sweep, 21.03, 105.85, "Name", "Hanoi", ...
                             "MinElevationAngle", minElevDeg);
    
    ac_sweep = access(sats_sweep, gs_sweep);
    st_sweep = accessStatus(ac_sweep);
    cov_pct  = 100 * mean(any(st_sweep, 1));
    
    fprintf('%-12d | %-14d | %15d deg | %16.1f%%\n', ...
            nSats, satsPerPlane, minElevDeg, cov_pct);
end
fprintf('=========================================================================\n');