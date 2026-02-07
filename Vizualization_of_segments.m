clear; clc; close all;

%% 1. Načítanie dát
load('parsovane_XYZ.mat'); % obsahuje: times1, X1, Y1, Z1, segmentTimes, fs

%% 2. Indexy úsekov 
idx_flat1 = times1 >= segmentTimes(1)  & times1 <= segmentTimes(2);
idx_down  = times1 >= segmentTimes(3)  & times1 <= segmentTimes(10);
idx_up    = times1 >= segmentTimes(11) & times1 <= segmentTimes(18);
idx_flat2 = times1 >= segmentTimes(19) & times1 <= segmentTimes(20);

flat_time1 = times1(idx_flat1) - times1(find(idx_flat1,1));
flat_time2 = times1(idx_flat2) - times1(find(idx_flat2,1)) + flat_time1(end) + mean(diff(times1));

flat_time = [flat_time1; flat_time2];
flat_x = [X1(idx_flat1); X1(idx_flat2)];
flat_y = [Y1(idx_flat1); Y1(idx_flat2)];
flat_z = [Z1(idx_flat1); Z1(idx_flat2)];

down_x = X1(idx_down);
down_y = Y1(idx_down);
down_z = Z1(idx_down);

up_x = X1(idx_up);
up_y = Y1(idx_up);
up_z = Z1(idx_up);

%% 3. Uloženie segmentov (X,Y,Z)
flat_segment = [flat_x, flat_y, flat_z];
down_segment = [down_x, down_y, down_z];
up_segment   = [up_x, up_y, up_z];

save('segments.mat', 'flat_segment', 'down_segment', 'up_segment', 'fs');

%% 4. Overenie vizuálne 
figure('Name', 'Ručná kontrola segmentov – osi X,Y,Z');
subplot(3,3,1); plot(flat_time, flat_x, 'b'); title('Rovinka X'); grid on;
subplot(3,3,2); plot(flat_time, flat_y, 'b'); title('Rovinka Y'); grid on;
subplot(3,3,3); plot(flat_time, flat_z, 'b'); title('Rovinka Z'); grid on;

subplot(3,3,4); plot(X1(idx_down), 'r'); title('Schody dole X'); grid on;
subplot(3,3,5); plot(Y1(idx_down), 'r'); title('Schody dole Y'); grid on;
subplot(3,3,6); plot(Z1(idx_down), 'r'); title('Schody dole Z'); grid on;

subplot(3,3,7); plot(X1(idx_up), 'g'); title('Schody hore X'); grid on;
subplot(3,3,8); plot(Y1(idx_up), 'g'); title('Schody hore Y'); grid on;
subplot(3,3,9); plot(Z1(idx_up), 'g'); title('Schody hore Z'); grid on;

sgtitle('Rozdelenie osí X,Y,Z podľa typu pohybu');
