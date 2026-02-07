clear; clc; close all;

%% 1. Načítanie uložených dát
load('parsovane_XYZ.mat');  % obsahuje: times1, X1, Y1, Z1, segmentTimes, fs

%% 2. Kontrola
if length(segmentTimes) ~= 20
    error('Očakáva sa 20 segmentových časov, našlo sa %d', length(segmentTimes));
end

%% 3. Definovanie úsekov podľa časov
% - Rovinka: 1→2 a 19→20 
% - Schody dole: 3→10
% - Schody hore: 11→18

idx_flat1 = times1 >= segmentTimes(1)  & times1 <= segmentTimes(2);
idx_down  = times1 >= segmentTimes(3)  & times1 <= segmentTimes(10);
idx_up    = times1 >= segmentTimes(11) & times1 <= segmentTimes(18);
idx_flat2 = times1 >= segmentTimes(19) & times1 <= segmentTimes(20);

%% 4. Spojenie rovinky 
flat_time1 = times1(idx_flat1) - times1(find(idx_flat1,1));
flat_time2 = times1(idx_flat2) - times1(find(idx_flat2,1)) + flat_time1(end) + mean(diff(times1));
flat_time = [flat_time1; flat_time2];

%  Spojené dáta pre každú os 
flat_X = [X1(idx_flat1); X1(idx_flat2)];
flat_Y = [Y1(idx_flat1); Y1(idx_flat2)];
flat_Z = [Z1(idx_flat1); Z1(idx_flat2)];

%  Schody dole 
time_down = times1(idx_down) - times1(find(idx_down,1));
down_X = X1(idx_down);
down_Y = Y1(idx_down);
down_Z = Z1(idx_down);

%  Schody hore 
time_up = times1(idx_up) - times1(find(idx_up,1));
up_X = X1(idx_up);
up_Y = Y1(idx_up);
up_Z = Z1(idx_up);

%% 5. Vykreslenie do 9 subplotov (3 osi × 3 typy pohybu)
figure('Name', 'Segmenty X, Y, Z - rovina / schody dole / schody hore', 'NumberTitle', 'off');

%  ROVINA 
subplot(3,3,1);
plot(flat_time, flat_X, 'r');
xlabel('Čas [s]'); ylabel('X');
title('X - Rovina'); grid on;

subplot(3,3,2);
plot(flat_time, flat_Y, 'g');
xlabel('Čas [s]'); ylabel('Y');
title('Y - Rovina'); grid on;

subplot(3,3,3);
plot(flat_time, flat_Z, 'b');
xlabel('Čas [s]'); ylabel('Z');
title('Z - Rovina'); grid on;

%  SCHODY DOLE 
subplot(3,3,4);
plot(time_down, down_X, 'r');
xlabel('Čas [s]'); ylabel('X');
title('X - Schody dole'); grid on;

subplot(3,3,5);
plot(time_down, down_Y, 'g');
xlabel('Čas [s]'); ylabel('Y');
title('Y - Schody dole'); grid on;

subplot(3,3,6);
plot(time_down, down_Z, 'b');
xlabel('Čas [s]'); ylabel('Z');
title('Z - Schody dole'); grid on;

%  SCHODY HORE 
subplot(3,3,7);
plot(time_up, up_X, 'r');
xlabel('Čas [s]'); ylabel('X');
title('X - Schody hore'); grid on;

subplot(3,3,8);
plot(time_up, up_Y, 'g');
xlabel('Čas [s]'); ylabel('Y');
title('Y - Schody hore'); grid on;

subplot(3,3,9);
plot(time_up, up_Z, 'b');
xlabel('Čas [s]'); ylabel('Z');
title('Z - Schody hore'); grid on;

sgtitle('Rozdelenie segmentov pohybu pre osi X, Y, Z');

%% 6. Uloženie segmentov do súboru
save('segments_XYZ.mat', ...
    'flat_X','flat_Y','flat_Z', ...
    'down_X','down_Y','down_Z', ...
    'up_X','up_Y','up_Z', ...
    'fs');

disp(' Segmenty pre osi X, Y, Z boli uložené do "segments_XYZ.mat"');
