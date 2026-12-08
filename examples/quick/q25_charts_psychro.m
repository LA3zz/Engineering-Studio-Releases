%% QUICK TEST 25: property charts and moist air (psychrometrics)
% Run with F5. Every line prints PASS or FAIL.
% The same charts are in APPS > Property Tables, Charts tab.
clear   % start fresh: an old variable named like a function would hide it

%% A T-s chart of water: the dome closes at the critical point
D = fluidchart('water', 'Ts');
check('critical point at 373.95 degC', abs(D.critical(2) - 273.15 - 373.946) < 0.01);
k = find(strcmp(D.lines.kind, 'p') & D.lines.value == 1e5);
check('a 1 bar isobar is drawn', numel(k) == 1);
x = D.lines.x{k};  y = D.lines.y{k};
i = find(abs(y - 473.15) == min(abs(y - 473.15)), 1);
check('it passes through steam at 200 degC, 1 bar', ...
      abs(x(i) - fluidprop('S', 'T', y(i), 'P', 1e5, 'water')) < 1e-6 * x(i));

%% A p-h chart of R134a: isotherms cross the dome at the saturation pressure
H = fluidchart('R134a', 'ph', 'Lines', 'T');
k = find(strcmp(H.lines.kind, 'T') & abs(H.lines.value - 273.15) < 1e-9);
psat = fluidprop('P', 'T', 273.15, 'x', 0, 'R134a');
check('0 degC isotherm flat at 293 kPa', sum(abs(H.lines.y{k} - psat) < 1e-3) >= 2);

%% Moist air at 25 degC, 50 % (ASHRAE)
A = moistair(298.15, 'RH', 0.5);
check('W = 9.9 g/kg', abs(A.W * 1000 - 9.93) < 0.05);
check('h = 50.4 kJ/kg dry air', abs(A.h / 1000 - 50.4) < 0.2);
check('wet bulb 17.9 degC', abs(A.Twb - 273.15 - 17.9) < 0.1);
check('dew point 13.9 degC', abs(A.Tdp - 273.15 - 13.9) < 0.1);
check('same state from the wet bulb', abs(moistair(298.15, 'Twb', A.Twb).RH - 0.5) < 1e-6);

%% Mixing and cooling
B = moistair(308.15, 'RH', 0.4);
M = airmix(A, 1, B, 2);
check('mixed W is the flow-weighted mean', abs(M.W - (A.W + 2 * B.W) / 3) < 1e-12);
R = aircool(B, 283.15);
check('cooled below the dew point: dehumidified', R.dehumidified && abs(R.out.RH - 1) < 1e-6);
check('condensate = W in - W out', abs(R.condensate - (B.W - R.out.W)) < 1e-12);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
