%% PARAMETER STUDY AND DESIGN OPTIMISATION: A CANTILEVER BEAM
% A rectangular steel cantilever (width b, height h, length L) carries a tip load F.
% Sweep the size, find which inputs matter most, then find the lightest beam that
% meets the stress and deflection limits.
clear   % start fresh: an old variable named like a function would hide it

F = 2000;  L = 1.0;  E = 200e9;  rho = 7850;      % N, m, Pa, kg/m^3
S_allow = 150e6;  d_allow = 0.005;                 % Pa, m

stress  = @(b, h) 6*F*L ./ (b .* h.^2);            % bending stress at the root
deflect = @(b, h) 4*F*L^3 ./ (E * b .* h.^3);       % tip deflection
mass    = @(b, h) rho * b .* h * L;

%% 1. Sweep: tip deflection for a range of heights and widths
h = linspace(0.03, 0.10, 15);
b = [0.02 0.03 0.05];
figure
sweep(@(h, b) 1000 * deflect(b, h), h, b, 'Names', {'height h (m)', 'b'})
ylabel('tip deflection (mm)')
[D, P] = sweep(@(h, b) deflect(b, h), h, b);       % D is 15-by-3

%% 2. Sensitivity: which input changes the deflection most?
x0 = [F; L; E; 0.03; 0.06];                         % F, L, E, b, h
defl = @(x) 4*x(1)*x(2)^3 / (x(3) * x(4) * x(5)^3);
figure
sensitivity(defl, x0, 'Names', {'F', 'L', 'E', 'b', 'h'})
S = sensitivity(defl, x0);
% elasticities: F 1, L 3, E -1, b -1, h -3 (the exponents of the formula)

%% 3. Optimise: lightest beam with stress and deflection within limits
nonlcon = @(x) deal([stress(x(1), x(2)) / S_allow - 1; ...
                     deflect(x(1), x(2)) / d_allow - 1], []);
lb = [0.01; 0.02];  ub = [0.10; 0.20];
[x, m] = fmincon(@(x) mass(x(1), x(2)), [0.05; 0.10], [], [], [], [], lb, ub, nonlcon);
fprintf('b = %.1f mm, h = %.1f mm, mass %.2f kg\n', 1000*x(1), 1000*x(2), m)
fprintf('stress %.0f MPa (limit %.0f), deflection %.2f mm (limit %.1f)\n', ...
        stress(x(1), x(2))/1e6, S_allow/1e6, 1000*deflect(x(1), x(2)), 1000*d_allow)

%% Self-checks
assert(isequal(size(D), [15 3]) && isequal(size(P), [45 2]))
assert(max(abs(S.Normalized - [1 3 -1 -1 -3])) < 1e-6)
assert(stress(x(1), x(2)) <= S_allow * 1.001 && deflect(x(1), x(2)) <= d_allow * 1.001)
disp('Parameter study checks passed.')
