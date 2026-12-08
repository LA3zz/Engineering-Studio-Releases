%% ENGINEERING FORMULA DATABASE
% About 145 standard formulas: search them, show one, solve for any unknown with units.
% The same is in a window: APPS > Formula Database (Ctrl+Shift+F).
clear   % start fresh: an old variable named like a function would hide it

formulas beam                       % search: every word must match
formula('cantilever_deflection')    % equation, variables, units, example

%% Solve for any variable, with units
% A 1.5 m steel cantilever (I = 8.33e-6 m^4) carries 2.5 kN at its tip.
d = solveformula('cantilever_deflection', 'delta', 'F', '2.5 kN', 'L', '1500 mm', ...
                 'E', '200 GPa', 'I', 8.33e-6, 'Unit', 'mm');
fprintf('Tip deflection: %.3f mm\n', d)

% Which load gives 5 mm? Same formula, other unknown.
F = solveformula('cantilever_deflection', 'F', 'delta', '5 mm', 'L', 1.5, ...
                 'E', '200 GPa', 'I', 8.33e-6, 'Unit', 'kN');
fprintf('Load for 5 mm: %.2f kN\n', F)

%% Electrical and fluids
I = solveformula('ohms_law', 'I', 'V', 5, 'R', '4.7 kohm', 'Unit', 'mA');
fprintf('LED resistor current: %.3f mA\n', I)
[P, unit] = solveformula('pump_power', 'P', 'rho', 1000, 'Q', '20 L/s', 'H', 30, ...
                         'eta', 0.75, 'Unit', 'kW');
fprintf('Pump power: %.2f %s\n', P, unit)

%% Two answers: a projectile's low and high trajectory
theta = solveformula('projectile_range', 'theta', 'R', 8.83, 'v', 10, 'Unit', 'deg');
fprintf('Launch angles: %.1f and %.1f degrees\n', theta(1), theta(2))

%% Control systems: response specs of s^2 + 4 s + 25
zeta = solveformula('zeta_from_char_eq', 'zeta', 'a1', 4, 'a0', 25);
PO = solveformula('percent_overshoot', 'PO', 'zeta', zeta);
ts = solveformula('settling_time_2pct', 'ts', 'zeta', zeta, 'wn', 5);
fprintf('zeta = %.2f, overshoot = %.1f %%, settling time = %.2f s\n', zeta, PO, ts)

%% Heat transfer: counterflow exchanger, LMTD method
dTlm = solveformula('lmtd', 'dTlm', 'dT1', 60, 'dT2', 20);
Q = solveformula('heat_exchanger_lmtd', 'Q', 'U', 500, 'A', 3, 'dTlm', dTlm, 'Unit', 'kW');
fprintf('LMTD = %.2f K, duty = %.1f kW\n', dTlm, Q)

%% Machine design: fatigue safety factor (modified Goodman)
n = solveformula('goodman', 'n', 'sa', '80 MPa', 'Se', '200 MPa', 'sm', '100 MPa', ...
                 'Sut', '600 MPa');
fprintf('Goodman safety factor: %.2f\n', n)

%% Self-checks (so this example also tests the database)
assert(abs(zeta - 0.4) < 1e-9 && abs(PO - 25.38) < 0.01 && abs(ts - 2) < 1e-9)
assert(abs(Q - 54.61) < 0.01)
assert(abs(n - 1.765) < 0.001)
assert(abs(d - 1.688) < 0.001)
assert(abs(F - 7.40) < 0.01)
assert(abs(I - 1.0638) < 0.0001)
assert(abs(P - 7.85) < 0.01)
assert(numel(theta) == 2 && abs(theta(1) + theta(2) - 90) < 0.01)
disp('All formula database checks passed.')
