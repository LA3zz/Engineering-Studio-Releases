%% QUICK TEST 5: differential equations
% Run with F5. Every line prints PASS or FAIL, then one figure compares the solvers.
clear   % start fresh: an old variable named like a function would hide it

%% First order: dy/dt = -2 y, y(0) = 1  ->  y = exp(-2 t)
f = @(t, y) -2 * y;
[t1, y1] = ode45(f, [0 2], 1);
check('ode45 matches exp(-2 t)', abs(y1(end) - exp(-4)) < 1e-5);
[t2, y2] = ode23(f, [0 2], 1);
check('ode23', abs(y2(end) - exp(-4)) < 1e-3);
[t3, y3] = ode113(f, [0 2], 1);
check('ode113', abs(y3(end) - exp(-4)) < 1e-5);

%% Stiff problem: ode15s
k = 1000;
[t4, y4] = ode15s(@(t, y) -k * (y - cos(t)), [0 1], 0);
check('ode15s on a stiff equation', abs(y4(end) - cos(1)) < 1e-2);

%% Second order as a system: mass-spring-damper, m x'' + c x' + k x = 0
m = 1; c = 0.4; ks = 4;
msd = @(t, z) [z(2); -(c * z(2) + ks * z(1)) / m];
opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[t5, z] = ode45(msd, linspace(0, 10, 201), [1; 0], opts);
wn = sqrt(ks / m); zeta = c / (2 * sqrt(ks * m)); wd = wn * sqrt(1 - zeta^2);
exact = exp(-zeta * wn * t5) .* (cos(wd * t5) + zeta * wn / wd * sin(wd * t5));
check('odeset tolerances and output times', numel(t5) == 201 && max(abs(z(:, 1) - exact)) < 1e-6);

figure;
plot(t5, z(:, 1), 'b', t5, exact, 'r--');
legend('ode45', 'exact'); xlabel('t (s)'); ylabel('x (m)'); grid on;
title('Damped vibration: solver against the exact solution');

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
