clear; clc; close all;

%% 1. Načítanie dát
data = load('schody.mat');
fields = fieldnames(data);
rawData = data.(fields{1});

Time = rawData.Timestamp;   % datetime
X = rawData.X;
Y = rawData.Y;
Z = rawData.Z;

%% 2. Relatívny čas
t0 = Time(1);
TimeSeconds = seconds(Time - t0);

%% 3. Nastavenie vzorkovacej frekvencie
fs = 100;  

%% 4. Interpolácia 
[X1, times1] = resample(X, TimeSeconds, fs, 1, 1);
[Y1, ~]      = resample(Y, TimeSeconds, fs, 1, 1);
[Z1, ~]      = resample(Z, TimeSeconds, fs, 1, 1);

%% 5. Vykreslenie 
figure('Name', 'Ručné označenie segmentov (X, Y, Z)', 'NumberTitle', 'off');

subplot(3,1,1);
plot(times1, X1, 'r');
xlabel('Čas [s]'); ylabel('X [m/s^2]');
title('Osa X');
grid on;

subplot(3,1,2);
plot(times1, Y1, 'g');
xlabel('Čas [s]'); ylabel('Y [m/s^2]');
title('Osa Y');
grid on;

subplot(3,1,3);
plot(times1, Z1, 'b');
xlabel('Čas [s]'); ylabel('Z [m/s^2]');
title('Osa Z');
grid on;

sgtitle('Klikni na začiatky a konce úsekov (rovina / schody)');
disp('➡️ Klikaj na začiatky a konce segmentov (napr. rovina, stop, dole...).');
disp('   Keď skončíš, stlač Enter.');

%% 6. Ručné označenie úsekov
[clickedX, ~] = ginput;

segmentTimes = sort(clickedX(:));

%% 7. Vykreslenie segmentov
subplot(3,1,1);
hold on; for i = 1:length(segmentTimes); xline(segmentTimes(i), '--k', 'LineWidth', 1); end

subplot(3,1,2);
hold on; for i = 1:length(segmentTimes); xline(segmentTimes(i), '--k', 'LineWidth', 1); end

subplot(3,1,3);
hold on; for i = 1:length(segmentTimes); xline(segmentTimes(i), '--k', 'LineWidth', 1); end

%% 8. Vytvorenie matíc úsekov podľa označených časov
numSegments = floor(length(segmentTimes)/2);
segmentsX = cell(numSegments,1);
segmentsY = cell(numSegments,1);
segmentsZ = cell(numSegments,1);

for i = 1:numSegments
    tStart = segmentTimes(2*i-1);
    tEnd   = segmentTimes(2*i);
    idx = times1 >= tStart & times1 <= tEnd;
    
    segmentsX{i} = X1(idx);
    segmentsY{i} = Y1(idx);
    segmentsZ{i} = Z1(idx);
end

%% 9. Uloženie výsledkov
save('parsovane_XYZ.mat', ...
    'times1', 'X1', 'Y1', 'Z1', ...
    'segmentTimes', 'segmentsX', 'segmentsY', 'segmentsZ', 'fs');

disp(' Dáta a segmenty boli uložené do "parsovane_XYZ.mat"');