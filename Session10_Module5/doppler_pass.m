startTime = datetime(2026,9,8,12,0,0);
sc = satelliteScenario(startTime, startTime + hours(24), 10);
sat = satellite(sc, 6928e3, 0, 53, 0, 0, 0, "Name","LEO-Sat");
gs = groundStation(sc, 21.03, 105.85, "Name","Hanoi");
ac = access(sat, gs);
intervals = accessIntervals(ac)
% Built-in Doppler shift along the pass at 12 GHz
[fd, t] = dopplershift(sat, gs, Frequency=12e9);
figure;
plot(t, fd/1e3, "LineWidth", 1.5);
grid on;
xlabel("Time");
ylabel("Doppler shift (kHz)");
title("LEO Doppler at 12 GHz: + approaching, 0 overhead, - receding");