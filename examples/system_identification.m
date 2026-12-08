%% SYSTEM IDENTIFICATION: A TRANSFER FUNCTION FROM MEASURED DATA
% A plant we pretend not to know is driven by a square wave with noise; its output is
% "measured" with a little sensor noise. arx and tfest fit models; compare shows the fit.
clear   % start fresh: an old variable named like a function would hide it

%% Make the measurements
rng(7)
Ts = 0.05;  t = (0:399)' * Ts;
u = sign(sin(2*pi*t/4)) + 0.3*randn(400, 1);    % input
plant = tf(4, [1 1.2 4]);                        % the "unknown" plant
y = lsim(c2d(plant, Ts), u, t);                  % zero-order-hold response
y = y + 0.02*randn(size(y));                     % sensor noise

%% Fit models
data = iddata(y, u, Ts);
[m1, info1] = arx(data, [2 2 1]);                % discrete ARX
[m2, info2] = tfest(data, 2, 0);                 % continuous, 2 poles, no zeros
m2
fprintf('ARX fit %.1f %%, tfest fit %.1f %%\n', info1.FitPercent, info2.FitPercent)

%% Compare and use the model
figure
compare(data, m1, m2)
figure
step(plant, 'k', m2, 'r--', 6)
legend('true plant', 'identified')

%% Self-checks
[num, den] = tfdata(m2);
assert(abs(den(2) - 1.2) < 0.05 && abs(den(3) - 4) < 0.1)
assert(abs(dcgain(m2) - 1) < 0.02)
assert(info2.FitPercent > 95)
disp('System identification checks passed.')
