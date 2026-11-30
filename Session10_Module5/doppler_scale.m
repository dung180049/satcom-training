c = 3e8;
mu = 3.986e14; % m^3/s^2
Re = 6378e3; % m
h = 550e3; % LEO altitude, m
r = Re + h;
v = sqrt(mu/r); % orbital speed, m/s (from Session 4)
% Worst-case Doppler = fc * v / c (satellite heading straight at you)
fc = [2e9, 12e9, 20e9, 30e9]; % S, Ku, Ka-down, Ka-up
fd = fc * v / c;
fprintf('LEO orbital speed = %.2f km/s\n\n', v/1e3);
for k = 1:numel(fc)
fprintf('fc = %5.1f GHz -> max Doppler = %6.1f kHz\n', fc(k)/1e9, fd(k)/1e3);
end