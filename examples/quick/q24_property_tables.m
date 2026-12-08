%% QUICK TEST 24: property tables (CoolProp): steam, refrigerants, interpolation
% Run with F5. Every line prints PASS or FAIL.
% The same lookups are in APPS > Property Tables.
clear   % start fresh: an old variable named like a function would hide it

%% Superheated steam at 1 MPa, 300 degC (Cengel table A-6)
S = fluidstate('steam', 'P', 1e6, 'T', 573.15);
check('vapour', strcmp(S.phase, 'vapour'));
check('h = 3051.6 kJ/kg', abs(S.h / 1000 - 3051.6) < 0.2);
check('s = 7.1246 kJ/kg K', abs(S.s / 1000 - 7.1246) < 2e-4);
check('v = 0.25799 m3/kg', abs(S.v - 0.25799) < 1e-4);
check('Tsat at 1 MPa = 179.88 degC', abs(S.Tsat - 273.15 - 179.88) < 0.02);

%% Wet steam at 100 degC: h = hf + x hfg
h = fluidprop('H', 'T', 373.15, 'x', [0 0.5 1], 'water');
check('hf = 419.17 kJ/kg', abs(h(1) / 1000 - 419.17) < 0.1);
check('hg = 2675.6 kJ/kg', abs(h(3) / 1000 - 2675.6) < 0.2);
check('half way at x = 0.5', abs(h(2) - (h(1) + h(3)) / 2) < 1e-6);

%% Saturation table: hfg = hg - hf and hfg = T sfg
T = sattable('water', 'T', [298.15 323.15 373.15]);
check('three rows', numel(T.T) == 3);
check('hfg = hg - hf', max(abs(T.hfg - (T.hg - T.hf))) < 1e-6);
check('hfg = T sfg (Clausius-Clapeyron)', max(abs(T.hfg - T.T .* T.sfg)) < 1e-3);

%% Interpolating a printed table: close, not exact
U = suptable('water', 1e6, [523.15 573.15]);
r = tableinterp(U, 'T', 548.15, 'h');
check('half way between the rows', abs(r.value - mean(r.rows(:, 2))) < 1e-6);
check('error under 0.5 kJ/kg', abs(r.error) < 500 && r.error ~= 0);

%% R134a at -10 degC: evaporator pressure about 2.006 bar
p = fluidprop('P', 'T', 263.15, 'x', 1, 'R134a');
check('R134a psat(-10 degC) = 2.006 bar', abs(p / 1e5 - 2.006) < 0.005);
C = fluidcrit('R134a');
check('critical point 101.06 degC', abs(C.Tc - 273.15 - 101.06) < 0.01);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
