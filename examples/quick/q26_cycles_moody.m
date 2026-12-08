%% QUICK TEST 26: cycles on real fluids and the Moody diagram
% Run with F5. Every line prints PASS or FAIL.
% The same in APPS > Property Tables, Cycles tab and Charts > Moody diagram.
clear   % start fresh: an old variable named like a function would hide it

%% Moran example 8.1: 8 MPa saturated vapour to 8 kPa
C = rankine(8e6, 8e3, []);
check('efficiency 37.1 %', abs(C.efficiency - 0.371) < 0.001);
check('turbine exit quality 0.6745', abs(C.x_exit - 0.6745) < 0.001);
check('pump work = v dp', abs(C.w_pump - C.w_pump_v_dp) < 0.01 * C.w_pump);
check('wet exit is flagged', ~isempty(C.notes));

%% Moran example 8.4: reheat to 440 degC at 0.7 MPa, 85 % turbine stages
R = rankine(8e6, 8e3, 753.15, 'EtaTurbine', 0.85, 'Reheat', [7e5 713.15], 'Power', 100e6);
check('efficiency 35.1 %', abs(R.efficiency - 0.351) < 0.002);
check('six states', numel(R.states.T) == 6);
check('mass flow = power / net work', abs(R.mass_flow - 100e6 / R.w_net) < 1e-9);

%% R134a refrigerator, -10 / 40 degC
Q = refcycle(263.15, 313.15);
check('throttle keeps h', abs(Q.states.h(4) - Q.states.h(3)) < 1e-6);
check('COP below Carnot', Q.COP < Q.COP_carnot);
check('heat pump COP = COP + 1', abs(Q.COP_heat_pump - Q.COP - 1) < 1e-9);

%% Moody diagram
P = moodypoint(2, 0.1, 1000, 1e-3, 4.6e-5);
check('Re 2e5, turbulent', abs(P.Re - 2e5) < 1e-6 && strcmp(P.regime, 'turbulent'));
check('Colebrook f = 0.0186', abs(P.f - 0.0186) < 2e-4);
L = moodypoint(0.01, 0.01, 1000, 1e-3);
check('laminar f = 64 / Re', abs(L.f - 64 / L.Re) < 1e-12);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
