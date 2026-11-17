startTime = datetime(2026,9,8,12,0,0);
stopTime = startTime + hours(6);
sc = satelliteScenario(startTime, stopTime, 60);
% Walker-Delta constellation: radius, inclination, total, planes, phasing
radius = 7000e3; % ~620 km altitude
inclination = 55; % degrees, covers Hanoi's latitude well
totalSats = 24;
numPlanes = 6;
phasing = 1;
sats = walkerDelta(sc, radius, inclination, totalSats, numPlanes, phasing, ...
"Name", "WalkerSat");
gs = groundStation(sc, 21.03, 105.85, "Name", "Hanoi");
ac = access(sats, gs);
intervals = accessIntervals(ac); % now many overlapping windows, not zero
% Measure coverage: fraction of time at least one satellite is in view
[status, t] = accessStatus(ac); % logical matrix, rows are satellites
covered = any(status, 1); % true whenever one or more are visible
fprintf('Constellation covers Hanoi %.1f%% of the time\n', 100*mean(covered));
v = satelliteScenarioViewer(sc);
play(sc);
