function finite_difference_derivative_demo()
% FINITE_DIFFERENCE_DERIVATIVE_DEMO
% Compare forward and central finite differences with an exact derivative.
%
% Run from this directory:
%   finite_difference_derivative_demo
%
% Example: f(x) = x^2 at x = 3 (dimensionless demonstration).
% The derivative is 2*x = 6. For dimensional data, derivative units are
% output-units per input-unit. The step h must be positive and finite.

f = @(x) x.^2;
x = 3.0;
h = 1e-5;
exact = 2 * x;

forward = forward_difference(f, x, h);
central = central_difference(f, x, h);

fprintf('Function: f(x) = x^2\n');
fprintf('Evaluation point: x = %.6f\n', x);
fprintf('Step size: h = %.2e\n', h);
fprintf('Exact derivative: %.10f\n', exact);
fprintf('Forward difference: %.10f\n', forward);
fprintf('Central difference: %.10f\n', central);
fprintf('Forward absolute error: %.3e\n', abs(forward - exact));
fprintf('Central absolute error: %.3e\n', abs(central - exact));

% Numerical checks: central difference is exact for a quadratic in
% exact arithmetic; forward difference for x^2 has error h at x=3.
assert(abs(central - exact) < 1e-8, ...
    'Central-difference check failed.');
assert(abs(abs(forward - exact) - h) < 1e-8, ...
    'Forward-difference error check failed.');

% Invalid step sizes must be rejected.
caught = false;
try
    central_difference(f, x, 0);
catch
    caught = true;
end
assert(caught, 'A zero step size should raise an error.');
fprintf('Numerical checks: PASS\n');
end


function derivative = forward_difference(f, x, h)
% Estimate f'(x) using [f(x+h)-f(x)]/h.
validate_inputs(x, h);
derivative = (f(x + h) - f(x)) / h;
end


function derivative = central_difference(f, x, h)
% Estimate f'(x) using [f(x+h)-f(x-h)]/(2h).
validate_inputs(x, h);
derivative = (f(x + h) - f(x - h)) / (2 * h);
end


function validate_inputs(x, h)
if ~isscalar(x) || ~isfinite(x)
    error('x must be a finite scalar.');
end
if ~isscalar(h) || ~isfinite(h) || h <= 0
    error('Step size h must be a positive finite scalar.');
end
end
