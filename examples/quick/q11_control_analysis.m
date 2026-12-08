%% QUICK TEST 11: control systems analysis
% Run with F5. Every line prints PASS or FAIL, then the standard plots open.
clear   % start fresh: an old variable named like a function would hide it

%% Models
G = tf(25, [1 4 25])              % wn = 5 rad/s, zeta = 0.4
check('tf poles', norm(sort(abs(pole(G))) - [5; 5]) < 1e-12);
[wn, zeta] = damp(G);
check('damp', abs(wn(1) - 5) < 1e-12 && abs(zeta(1) - 0.4) < 1e-12);
check('dcgain', abs(dcgain(G) - 1) < 1e-12);
Z = zpk([], [-1 -2], 2);
check('zpk', abs(dcgain(Z) - 1) < 1e-12);
S = ss(G);
[A, B, C, D] = ssdata(S);
check('ss / ssdata keep the poles', norm(sort(abs(eig(A))) - [5; 5]) < 1e-10);

%% Time response
info = stepinfo(G);
check('stepinfo overshoot = exp(-pi zeta / sqrt(1 - zeta^2))', ...
      abs(info.Overshoot - 100 * exp(-pi * 0.4 / sqrt(1 - 0.16))) < 0.5);

%% Feedback and margins
L = tf(10, [1 3 2 0]);
T = feedback(L, 1);
check('feedback: gain 10 is past the margin, so unstable', any(real(pole(T)) > 0));
T2 = feedback(tf(5, [1 3 2 0]), 1);
check('feedback: gain 5 is stable', all(real(pole(T2)) < 0));
[Gm, Pm] = margin(L);
check('margin gives a gain margin of 0.6', abs(Gm - 0.6) < 1e-6 && Pm < 0);

%% Discrete time
Gd = c2d(G, 0.05);
check('c2d keeps the DC gain', abs(dcgain(Gd) - 1) < 1e-9);

%% Plots
figure; step(G); title('step');
figure; bode(G);
figure; rlocus(L);
figure; nyquist(L);
figure; pzmap(G);
disp('PASS  step, bode, rlocus, nyquist and pzmap plotted')

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
