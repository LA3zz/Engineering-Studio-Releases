%% Property tables: steam and refrigerant states with CoolProp
% fluidprop / fluidstate / sattable / suptable / tableinterp (all SI: K, Pa, J/kg).
% The same in a window: APPS > Property Tables.

%% A simple Rankine cycle: 8 MPa, 480 degC to 8 kPa
p_hi = 8e6;  p_lo = 8e3;  T3 = 480 + 273.15;
S3 = fluidstate('water', 'P', p_hi, 'T', T3);           % turbine inlet
h4 = fluidprop('H', 'P', p_lo, 'S', S3.s, 'water');      % isentropic expansion
x4 = fluidprop('x', 'P', p_lo, 'S', S3.s, 'water');
h1 = fluidprop('H', 'P', p_lo, 'x', 0, 'water');         % condenser exit
v1 = fluidprop('V', 'P', p_lo, 'x', 0, 'water');
h2 = h1 + v1 * (p_hi - p_lo);                            % pump work
eta = ((S3.h - h4) - (h2 - h1)) / (S3.h - h2);
fprintf('Rankine: turbine exit quality %.3f, efficiency %.1f %%\n', x4, 100 * eta)

%% A vapour-compression refrigerator with R134a: -10 degC evaporator, 0.9 MPa condenser
h1 = fluidprop('H', 'T', 263.15, 'x', 1, 'R134a');
s1 = fluidprop('S', 'T', 263.15, 'x', 1, 'R134a');
h2 = fluidprop('H', 'P', 9e5, 'S', s1, 'R134a');
h3 = fluidprop('H', 'P', 9e5, 'x', 0, 'R134a');
COP = (h1 - h3) / (h2 - h1);
fprintf('R134a refrigerator: COP %.2f\n', COP)

%% Saturation curve of water on a T-s diagram
T = sattable('water', 'T', linspace(273.16, 645, 60));
figure
plot(T.sf / 1000, T.T - 273.15, T.sg / 1000, T.T - 273.15); grid on
xlabel('s (kJ/kg K)'); ylabel('T (degC)'); title('Water: saturation dome')
legend('liquid', 'vapour')

%% The Rankine cycle on a T-s chart
D = fluidchart('water', 'Ts', 'Lines', 'px');
figure; hold on
for k = 1:numel(D.lines.x)
    plot(D.lines.x{k} / 1000, D.lines.y{k} - 273.15)
end
s = [fluidprop('S', 'P', p_lo, 'x', 0, 'water'), S3.s, S3.s] / 1000;
plot(s, [fluidprop('T', 'P', p_lo, 'x', 0, 'water'), T3, ...
         fluidprop('T', 'P', p_lo, 'S', S3.s, 'water')] - 273.15, 'o')
xlabel('s (kJ/kg K)'); ylabel('T (degC)'); title('Water T-s chart'); grid on

%% Air conditioning: cool and dehumidify 32 degC, 60 % air to 13 degC, mix with return air
out = moistair(305.15, 'RH', 0.6);
R = aircool(out, 286.15);
room = moistair(297.15, 'RH', 0.5);
M = airmix(R.out, 1, room, 2);
fprintf('Coil: %.1f kJ/kg dry air removed, %.2f g/kg condensed; mixed air %.1f degC, RH %.0f %%\n', ...
        -R.q / 1000, 1000 * R.condensate, M.T - 273.15, 100 * M.RH)

%% The same cycles with the cycle commands, and a pipe on the Moody diagram
RC = rankine(8e6, 8e3, 753.15, 'EtaTurbine', 0.85, 'Reheat', [7e5 713.15], 'Power', 100e6);
fprintf('Reheat Rankine, 85 %% turbine: efficiency %.1f %%, %.1f kg/s for 100 MW\n', ...
        100 * RC.efficiency, RC.mass_flow)
QC = refcycle(263.15, 313.15, 'Fluid', 'R134a', 'Superheat', 5, 'Subcool', 3, ...
              'EtaComp', 0.8, 'Capacity', 10e3);
fprintf('R134a, real compressor: COP %.2f, %.2f kW for 10 kW of cooling\n', QC.COP, ...
        QC.power / 1000)
P = moodypoint(2, 0.1, 998, 1.0e-3, 4.6e-5);
fprintf('Water at 2 m/s in a 100 mm steel pipe: Re %.3g, f %.4f, %.0f Pa/m\n', P.Re, P.f, ...
        P.dp_per_m)

%% Self-checks
assert(abs(RC.efficiency - 0.351) < 0.002 && QC.COP < COP && P.f > 0.018)
assert(R.dehumidified && R.q < 0 && M.T > R.out.T && M.T < room.T)
assert(eta > 0.35 && eta < 0.45 && x4 > 0.75 && x4 < 0.85)
assert(COP > 3 && COP < 5)
disp('Property table checks passed.')
