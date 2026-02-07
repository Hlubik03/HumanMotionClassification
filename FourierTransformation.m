clear; clc; close all;

%% 1. Načítanie dát zo súboru s pripravenými segmentmi
load('segments.mat');  % obsahuje: flat_segment, down_segment, up_segment, fs
% Každý segment má stĺpce [X, Y, Z]

%% 2. Odstránenie DC zložky (odčítanie priemeru z každej osi)
flat_segment = flat_segment - mean(flat_segment);
down_segment = down_segment - mean(down_segment);
up_segment   = up_segment   - mean(up_segment);

%% 3. Výpočet FFT pre všetky osi

for i = 1:3
    N_flat = length(flat_segment(:,i));
    Y_flat = fft(flat_segment(:,i));
    P2_flat = abs(Y_flat / N_flat);
    P1_flat = P2_flat(1:N_flat/2+1);
    P1_flat(2:end-1) = 2 * P1_flat(2:end-1);
    f_flat = fs * (0:(N_flat/2)) / N_flat;
    flat_spectra{i} = P1_flat;
    flat_freq{i} = f_flat;
end

% --- Schody dole ---
for i = 1:3
    N_down = length(down_segment(:,i));
    Y_down = fft(down_segment(:,i));
    P2_down = abs(Y_down / N_down);
    P1_down = P2_down(1:N_down/2+1);
    P1_down(2:end-1) = 2 * P1_down(2:end-1);
    f_down = fs * (0:(N_down/2)) / N_down;
    down_spectra{i} = P1_down;
    down_freq{i} = f_down;
end

% --- Schody hore ---
for i = 1:3
    N_up = length(up_segment(:,i));
    Y_up = fft(up_segment(:,i));
    P2_up = abs(Y_up / N_up);
    P1_up = P2_up(1:N_up/2+1);
    P1_up(2:end-1) = 2 * P1_up(2:end-1);
    f_up = fs * (0:(N_up/2)) / N_up;
    up_spectra{i} = P1_up;
    up_freq{i} = f_up;
end

%% 4. Vykreslenie – 9 grafov (3 osi × 3 typy pohybu)
figure('Name', 'FFT pre osi X, Y, Z a typy pohybov', 'NumberTitle', 'off');

titles_flat = {'Rovinka – os X', 'Rovinka – os Y', 'Rovinka – os Z'};
titles_down = {'Schody dole – os X', 'Schody dole – os Y', 'Schody dole – os Z'};
titles_up   = {'Schody hore – os X', 'Schody hore – os Y', 'Schody hore – os Z'};

colors = {'b', 'r', 'g'};

% --- Rovinka ---
for i = 1:3
    subplot(3,3,i);
    plot(flat_freq{i}, flat_spectra{i}, colors{1}, 'LineWidth', 1.2);
    title(titles_flat{i});
    xlabel('Frekvencia [Hz]');
    ylabel('Amplitúda');
    grid on;
end

% --- Schody dole ---
for i = 1:3
    subplot(3,3,i+3);
    plot(down_freq{i}, down_spectra{i}, colors{2}, 'LineWidth', 1.2);
    title(titles_down{i});
    xlabel('Frekvencia [Hz]');
    ylabel('Amplitúda');
    grid on;
end

% --- Schody hore ---
for i = 1:3
    subplot(3,3,i+6);
    plot(up_freq{i}, up_spectra{i}, colors{3}, 'LineWidth', 1.2);
    title(titles_up{i});
    xlabel('Frekvencia [Hz]');
    ylabel('Amplitúda');
    grid on;
end

sgtitle('Frekvenčné spektrá pre osi X, Y, Z – Rovinka / Schody dole / Schody hore');
