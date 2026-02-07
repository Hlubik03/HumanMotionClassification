clear; clc; close all;

%% 1. Načítanie dát
load('segments.mat'); % flat_segment, down_segment, up_segment, fs

%% 2. Odčítanie DC zložky
flat_segment = flat_segment - mean(flat_segment);
down_segment = down_segment - mean(down_segment);
up_segment   = up_segment   - mean(up_segment);

%% 3. FFT pre segmenty a pásmo 8-12 Hz
segments = {flat_segment, down_segment, up_segment};
labels = {'Rovina', 'Schody dole', 'Schody hore'};
colors = {'b', 'r', 'g'};
freqMin = 5; freqMax = 10;

scatterData = cell(1,3); % na ukladanie bodov okolo centroidu

figure('Name','Klasifikácia pohybu – centrá a elipsy','NumberTitle','off'); hold on;

hLegend = gobjects(1,3); 


for s = 1:3
    data = segments{s};
    N = size(data,1);

    % FFT os X
    Yx = fft(data(:,1));
    P2x = abs(Yx / N);
    nHalf = floor(N/2);
    P1x = P2x(1:nHalf+1); P1x(2:end-1)=2*P1x(2:end-1);
    fx = fs*(0:nHalf)/N;

    % FFT os Y
    Yy = fft(data(:,2));
    P2y = abs(Yy / N);
    P1y = P2y(1:nHalf+1); P1y(2:end-1)=2*P1y(2:end-1);
    fy = fs*(0:nHalf)/N;

    % výber pásma 8-12 Hz
    idxX = fx>=freqMin & fx<=freqMax;
    idxY = fy>=freqMin & fy<=freqMax;

    Xband = P1x(idxX);
    Yband = P1y(idxY);

    % centroid (stred bodov)
    mu = [mean(Xband), mean(Yband)];

    % rozptyl (covariance) na elipsu
    Sigma = cov([Xband(:), Yband(:)]);

    % vykreslenie centroidu
    hLegend(s) = plot(mu(1), mu(2), 'o', 'MarkerSize',8,'MarkerFaceColor',colors{s}, ...
        'MarkerEdgeColor','k'); 

    % elipsa okolo centroidu
    theta = linspace(0,2*pi,100);
    [V,D] = eig(Sigma);
    a = (V*sqrt(D))*[cos(theta(:))'; sin(theta(:))'];
    plot(mu(1)+a(1,:), mu(2)+a(2,:), 'Color', colors{s}, 'LineWidth',2);

    % body okolo centroidu na vizualizáciu variability
    numPoints = 150;
    rng(s); % reproducibility
    points = (V*sqrt(D))*[0.5*randn(1,numPoints); 0.5*randn(1,numPoints)] + mu';
    scatterData{s} = points';
    scatter(points(1,:), points(2,:), 15, colors{s}, 'filled', 'MarkerFaceAlpha',0.5);
end

xlabel('Amplitúda FFT osi X [8-12 Hz]');
ylabel('Amplitúda FFT osi Y [8-12 Hz]');
title('Klasifikácia pohybu');


% prehľadná legenda 
legend(hLegend, labels, 'Location','Best');

grid on; axis equal; axis tight;
hold off;
saveas(gcf, 'Klasifikacia.png');
