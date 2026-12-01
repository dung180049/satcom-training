load coastlines % provides coastlat, coastlon
figure; worldmap('World');
plotm(coastlat, coastlon); % draw the coastlines
% Mark ground stations that might receive Earth observation data
stations = [ 21.03 105.85; % Hanoi
48.85 2.35; % Paris
-33.87 151.21]; % Sydney
names = {'Hanoi','Paris','Sydney'};
for k = 1:size(stations,1)
plotm(stations(k,1), stations(k,2), 'r*', 'MarkerSize', 10);
textm(stations(k,1), stations(k,2)+3, names{k});
end
title('Ground stations on a world map');