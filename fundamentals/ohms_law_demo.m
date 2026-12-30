%% Ohm's law fundamentals exercise
% SI units: voltage (V), current (A), resistance (ohm).
% Run this script in MATLAB or GNU Octave.

clear;
clc;

% Example 1: calculate voltage, V = I * R.
current_A = 0.5;
resistance_ohm = 24;
voltage_V = current_A * resistance_ohm;

% Example 2: calculate current, I = V / R.
supply_voltage_V = 12;
load_resistance_ohm = 24;
load_current_A = supply_voltage_V / load_resistance_ohm;

% Example 3: calculate resistance, R = V / I.
measured_voltage_V = 12;
measured_current_A = 0.5;
calculated_resistance_ohm = measured_voltage_V / measured_current_A;

% Basic numerical checks.
assert(abs(voltage_V - 12) < 1e-12);
assert(abs(load_current_A - 0.5) < 1e-12);
assert(abs(calculated_resistance_ohm - 24) < 1e-12);

fprintf('Voltage:    %.2f V\n', voltage_V);
fprintf('Current:    %.2f A\n', load_current_A);
fprintf('Resistance: %.2f ohm\n', calculated_resistance_ohm);
