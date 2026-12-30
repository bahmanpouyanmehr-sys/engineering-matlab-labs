%% Equivalent resistance: series and parallel
% Resistance values are in ohms (ohm).
% Run in MATLAB or GNU Octave.

clear;
clc;

resistors_ohm = [100, 220, 330];

% Validate the input before calculating.
assert(~isempty(resistors_ohm), 'Provide at least one resistor.');
assert(all(resistors_ohm > 0), 'All resistances must be positive.');

% Series: equivalent resistance is the sum.
series_ohm = sum(resistors_ohm);

% Parallel: reciprocal of the sum of reciprocals.
parallel_ohm = 1 / sum(1 ./ resistors_ohm);

% Basic checks: series exceeds every individual resistor;
% parallel is smaller than the smallest individual resistor.
assert(abs(series_ohm - 650) < 1e-12);
assert(parallel_ohm > 0 && parallel_ohm < min(resistors_ohm));

fprintf('Resistors: [%s] ohm\n', num2str(resistors_ohm));
fprintf('Series equivalent:   %.2f ohm\n', series_ohm);
fprintf('Parallel equivalent: %.2f ohm\n', parallel_ohm);
