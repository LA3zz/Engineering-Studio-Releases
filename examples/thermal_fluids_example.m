% Fluids and Heat Transfer from a script (all SI, temperatures in kelvin).
% The same engines as the Fluids and Heat Transfer apps.

%% Fluids and cross-sections
W = flfluid('water', 293.15, 101325);
fprintf('Water at 20 C: rho %.1f kg/m^3, mu %.3g Pa s\n', W.rho, W.mu);
oil = flfluid('Engine oil SAE 30', 333.15);
fprintf('SAE 30 at 60 C: mu %.4f Pa s\n', oil.mu);
S = flsection('Rectangle', 0.05, 0.03);
fprintf('50 x 30 mm duct: Dh %.1f mm, laminar f Re %.1f\n', S.Dh*1e3, S.fRe);

%% A pumped line from a sump to a tank 20 m up
segs = [5 0.08 45e-6 0 2.5; 60 0.065 45e-6 20 4];   % [L D eps rise K]
pump = [0 32 0; 0.01 29 0.65; 0.02 21 0.75; 0.03 8 0.6];   % [Q H eta]
R = pipesystem(W, segs, 'Z1', 0, 'Z2', 20, 'Pump', pump);
fprintf('Operating point: %.2f L/s at %.1f m, efficiency %.0f %%\n', R.Q*1e3, R.H_pump, ...
        R.efficiency*100);

%% A looped network fed by one reservoir
nodes = [30 0 40; 10 0.01 NaN; 8 0.015 NaN; 5 0.005 NaN];   % [z demand head]
pipes = [1 2 500 0.15; 2 3 300 0.1; 2 4 400 0.1; 3 4 200 0.08];   % [from to L D]
N = pipenetwork(W, nodes, pipes);
fprintf('Pipe flows (L/s):'); fprintf(' %.2f', N.Q*1e3); fprintf('\n');

%% An air duct and an orifice plate
air = flfluid('air', 293.15, 101325);
D = ductflow(air, 'rectangular', 0.5, 20, 0.4, 0.25, 'K', 1.5);
fprintf('Duct: %.1f m/s, %.0f Pa, fan %.0f W\n', D.V, D.dp, D.fan_power);
M = flowmeter('orifice', 0.1, 0.05, W, 'dp', 20e3);
fprintf('Orifice: %.2f L/s (C = %.4f)\n', M.Q*1e3, M.C);

%% Oil cooled in a water-jacketed tube
H = heatedpipe(oil, 0.05, 363.15, 3, 0.012, 'Wall', 303.15, 'Target', 333.15);
fprintf('Oil outlet %.1f C, %.0f W, %s, 60 C reached after %.2f m\n', ...
        H.T_out - 273.15, -H.Q, H.regime, H.L_target);

%% Walls, insulation, fins, heat sinks
Wl = layeredwall([0.1 0.7; 0.05 0.035; 0.012 0.17], 293.15, 268.15, 8, 25);
fprintf('Wall: U = %.3f W/m^2K\n', Wl.U);
P = insulatedpipe(0.05, 0.004, 45, [0.04 0.04], 423.15, 293.15);
fprintf('Insulated pipe: %.1f W/m (bare %.0f), surface %.1f C\n', P.q, P.q_bare, ...
        P.T_surface - 273.15);
Fn = finsolve('pin', 200, 40, 0.05, 0.005, 373.15, 298.15);
fprintf('Pin fin: %.2f W, efficiency %.2f\n', Fn.q, Fn.efficiency);
Hs = heatsink(0.1, 0.1, 0.03, 0.002, 12, 200, 298.15, 'Power', 20);
fprintf('Heat sink: base %.1f C, R %.2f K/W\n', Hs.T_base - 273.15, Hs.R);

%% Cooling, exchangers, radiation, 2-D conduction
C = coolingtime('sphere', 0.025, 50, 7800, 460, 100, 573.15, 293.15, 1800, ...
                'Target', 323.15);
fprintf('Steel ball to 50 C at the centre: %.0f s (Bi %.3f)\n', C.t_target, C.Biot);
X = heatexchanger('counter', 1, 4180, 363.15, 2, 4180, 293.15, 'UA', 5000);
fprintf('Exchanger: %.1f kW, hot out %.1f C\n', X.q/1e3, X.Th_out - 273.15);
F12 = viewfactor('disks', 0.1, 0.1, 0.2);
fprintf('Disks: F12 = %.4f\n', F12);
E = radexchange('cylinders', 0.05, 0.1, 1, 800, 0.8, 300, 0.5);
fprintf('Cylinders: %.0f W from the inner one\n', E.q(1));
P2 = conduct2d(0.2, 0.1, 50, 'Left', 373.15, 'Right', [293.15 25], 'Nx', 40, 'Ny', 20);
fprintf('Plate: %.1f to %.1f C, %.1f W in on the left\n', P2.T_min - 273.15, ...
        P2.T_max - 273.15, P2.heat.left);
