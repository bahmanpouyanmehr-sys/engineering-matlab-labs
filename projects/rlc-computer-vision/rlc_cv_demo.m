function rlc_cv_demo()
% RLC_CV_DEMO Simulate an RLC response and recover its plotted trace.
% Compatible with MATLAB and GNU Octave using core functionality only.
%
% Run this function from its directory:
%   rlc_cv_demo
%
% The generated PNG is a calibrated demonstration image, not a measured
% oscilloscope capture or real ATmega32 acquisition.

clc;
close all;

%% 1. Circuit parameters (SI units)
R = 20;             % Resistance, ohm
L = 10e-3;          % Inductance, henry
C = 10e-6;          % Capacitance, farad
V0 = 5;             % Initial capacitor voltage, volt

alpha = R / (2 * L);
omega0 = 1 / sqrt(L * C);

if alpha >= omega0
    error('This demo requires an underdamped circuit: alpha < omega0.');
end

omegad = sqrt(omega0^2 - alpha^2);
tEnd = 15e-3;
sampleCount = 1501;
t = linspace(0, tEnd, sampleCount);

% Natural response for Vc(0)=V0 and dVc(0)/dt=0.
vc = V0 .* exp(-alpha .* t) .* ...
    (cos(omegad .* t) + (alpha / omegad) .* sin(omegad .* t));

%% 2. Render a calibrated chart image
% A deliberately fixed plot rectangle makes pixel-to-data calibration
% explicit and reproducible for this computer-vision exercise.
imageWidth = 1000;
imageHeight = 600;
xLeft = 100;
xRight = 940;
yTop = 60;
yBottom = 500;
vMin = -2.5;
vMax = 5.5;

rgb = uint8(255 * ones(imageHeight, imageWidth, 3));

% Draw light-gray grid lines.
gridColor = uint8([220, 220, 220]);
for k = 0:5
    xPixel = round(xLeft + k * (xRight - xLeft) / 5);
    rgb = draw_line(rgb, xPixel, yTop, xPixel, yBottom, gridColor, 1);
end
for k = 0:4
    yPixel = round(yTop + k * (yBottom - yTop) / 4);
    rgb = draw_line(rgb, xLeft, yPixel, xRight, yPixel, gridColor, 1);
end

% Draw dark plot borders and axes.
axisColor = uint8([35, 35, 35]);
rgb = draw_line(rgb, xLeft, yTop, xLeft, yBottom, axisColor, 2);
rgb = draw_line(rgb, xRight, yTop, xRight, yBottom, axisColor, 2);
rgb = draw_line(rgb, xLeft, yBottom, xRight, yBottom, axisColor, 2);
rgb = draw_line(rgb, xLeft, yTop, xRight, yTop, axisColor, 2);

% Map simulated samples to image pixels and draw the red waveform.
xPixels = round(xLeft + (t ./ tEnd) .* (xRight - xLeft));
yPixels = round(yBottom - ((vc - vMin) ./ (vMax - vMin)) .* ...
    (yBottom - yTop));
curveColor = uint8([220, 25, 35]);

for k = 1:(numel(xPixels) - 1)
    rgb = draw_line(rgb, xPixels(k), yPixels(k), ...
        xPixels(k + 1), yPixels(k + 1), curveColor, 3);
end

imageFile = fullfile(pwd, 'rlc_signal_cv.png');
imwrite(rgb, imageFile);

%% 3. Computer-vision stage: segment the red trace
loadedImage = imread(imageFile);
red = double(loadedImage(:, :, 1));
green = double(loadedImage(:, :, 2));
blue = double(loadedImage(:, :, 3));

% The red trace is bright in R and substantially lower in G and B.
redMask = red > 150 & red > 1.5 .* green & red > 1.5 .* blue;

% Keep only pixels inside the calibrated plot rectangle.
[rows, columns] = find(redMask);
inside = columns >= xLeft & columns <= xRight & ...
         rows >= yTop & rows <= yBottom;
rows = rows(inside);
columns = columns(inside);

if isempty(rows)
    error('No red curve pixels detected in the generated image.');
end

% Convert image coordinates back to physical coordinates.
tRecovered = ((columns - xLeft) ./ (xRight - xLeft)) .* tEnd;
vRecovered = vBottom_to_voltage(rows, yTop, yBottom, vMin, vMax);

% Sort points by time for a meaningful line plot.
[tRecovered, order] = sort(tRecovered);
vRecovered = vRecovered(order);

%% 4. Quantify image-recovery error
% Compare recovered pixel points with the analytical response at their
% corresponding times. Rasterization and pixel quantization cause error.
vcAtRecoveredTimes = V0 .* exp(-alpha .* tRecovered) .* ...
    (cos(omegad .* tRecovered) + ...
    (alpha / omegad) .* sin(omegad .* tRecovered));
rmse = sqrt(mean((vRecovered - vcAtRecoveredTimes).^2));

fprintf('RLC parameters: R = %.2f ohm, L = %.4g H, C = %.4g F\n', R, L, C);
fprintf('alpha = %.2f rad/s, omega0 = %.2f rad/s\n', alpha, omega0);
fprintf('Recovered image pixels: %d\n', numel(tRecovered));
fprintf('Image-recovery RMSE: %.5f V\n', rmse);
fprintf('Saved chart image: %s\n', imageFile);

%% 5. Display original and recovered waveforms
figure('Name', 'RLC Computer Vision Demo');
plot(t .* 1e3, vc, 'b-', 'LineWidth', 1.8);
hold on;
plot(tRecovered .* 1e3, vRecovered, 'r.', 'MarkerSize', 5);
grid on;
xlabel('Time (ms)');
ylabel('Capacitor voltage (V)');
title('RLC response: analytical signal vs image-recovered trace');
legend('Analytical response', 'Recovered from PNG', 'Location', 'best');
hold off;

end


function voltage = vBottom_to_voltage(rows, yTop, yBottom, vMin, vMax)
% Convert image row coordinates into voltage values.
voltage = vMin + ((yBottom - double(rows)) ./ (yBottom - yTop)) .* ...
    (vMax - vMin);
end


function image = draw_line(image, x1, y1, x2, y2, color, thickness)
% Draw a clipped line into an RGB image using integer raster coordinates.
steps = max(abs(x2 - x1), abs(y2 - y1)) + 1;
x = round(linspace(x1, x2, steps));
y = round(linspace(y1, y2, steps));
radius = floor(thickness / 2);

for k = 1:steps
    for dy = -radius:radius
        for dx = -radius:radius
            xx = x(k) + dx;
            yy = y(k) + dy;
            if xx >= 1 && xx <= size(image, 2) && ...
                    yy >= 1 && yy <= size(image, 1)
                image(yy, xx, 1) = color(1);
                image(yy, xx, 2) = color(2);
                image(yy, xx, 3) = color(3);
            end
        end
    end
end
end
