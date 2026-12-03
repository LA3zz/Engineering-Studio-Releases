%% STATISTICS, SIGNAL PROCESSING AND THE NEWER TOOLBOXES
% Exercises the functions added in 0.9 and checks them against known values.
% Each check prints PASS or FAIL. Figures: a filtered signal, its spectrum and a pie chart.

clear; close all
np = 0; nf = 0;

%% Statistics
x = [2 4 4 4 5 5 7 9];
[np, nf] = check(np, nf, 'mean/std/var', mean(x) == 5 && abs(std(x, 1) - 2) < 1e-12 && abs(var(x) - 32/7) < 1e-12);
[np, nf] = check(np, nf, 'mode/median', mode(x) == 4 && median(x) == 4.5);
R = corrcoef([1 2 3 4], [2 4 6 8.5]);
[np, nf] = check(np, nf, 'corrcoef', abs(R(1,2) - 0.998381) < 1e-6);
[np, nf] = check(np, nf, 'normpdf/normcdf', abs(normpdf(0) - 0.398942) < 1e-6 && abs(normcdf(1.96) - 0.975) < 1e-4);
[np, nf] = check(np, nf, 'norminv/tinv', abs(norminv(0.975) - 1.959964) < 1e-6 && abs(tinv(0.975, 10) - 2.228139) < 1e-6);
[np, nf] = check(np, nf, 'sum all / omitnan', sum([1 2; 3 4], 'all') == 10 && mean([1 NaN 3], 'omitnan') == 2);

%% Signal processing
fs = 1000; t = 0:1/fs:1-1/fs;
s = sin(2*pi*50*t) + 0.5*sin(2*pi*200*t);
[b, a] = butter(4, 100/(fs/2));
y = filtfilt(b, a, s);
[np, nf] = check(np, nf, 'butter + filtfilt removes 200 Hz', abs(max(y(200:800)) - 1) < 0.05);
[pxx, f] = pwelch(s, [], [], [], fs);
[~, k] = max(pxx);
[np, nf] = check(np, nf, 'pwelch peak at 50 Hz', abs(f(k) - 50) < 5);
[np, nf] = check(np, nf, 'conv/deconv', isequal(conv([1 2], [1 3]), [1 5 6]) && isequal(deconv([1 5 6], [1 2]), [1 3]));
[pk, loc] = findpeaks([0 3 1 5 2 0]);
[np, nf] = check(np, nf, 'findpeaks', isequal(pk, [3 5]) && isequal(loc, [2 4]));
figure; plot(t(1:200), s(1:200), t(1:200), y(1:200)); title('Low-pass filtered signal'); legend('raw', 'filtfilt')
figure; plot(f, 10*log10(pxx)); xlabel('Hz'); ylabel('dB/Hz'); title('Welch spectrum')

%% Optimization and matrices
xopt = fmincon(@(v) (v(1)-1)^2 + (v(2)-2)^2, [0 0], [1 1], 2);
[np, nf] = check(np, nf, 'fmincon with x1+x2<=2', norm(xopt(:) - [0.5; 1.5]) < 1e-3);
[np, nf] = check(np, nf, 'expm/logm', norm(logm(expm([0 1; -1 0])) - [0 1; -1 0]) < 1e-8);
[np, nf] = check(np, nf, 'kron/pinv', isequal(kron([1 2], [1; 1]), [1 2; 1 2]) && norm(pinv([1 2; 2 4]) * [1 2; 2 4] * [1; 2] - [1; 2]) < 1e-10);
[V, D] = eig([2 0; 0 3], [1 0; 0 2]);
[np, nf] = check(np, nf, 'generalized eig', norm(sort(diag(D)) - [1.5; 2]) < 1e-12);

%% Gas dynamics (Aerospace Toolbox names)
[~, T, P, ~, A] = flowisentropic(1.4, 2);
[np, nf] = check(np, nf, 'flowisentropic M=2', abs(T - 0.5556) < 1e-4 && abs(P - 0.1278) < 1e-4 && abs(A - 1.6875) < 1e-4);
[~, ~, ~, ~, M2] = flownormalshock(1.4, 2);
[np, nf] = check(np, nf, 'flownormalshock M=2', abs(M2 - 0.5774) < 1e-4);
[~, nu] = flowprandtlmeyer(1.4, 2);
[np, nf] = check(np, nf, 'flowprandtlmeyer M=2', abs(nu - 26.38) < 0.01);

%% Engineering economics (Financial Toolbox names)
[np, nf] = check(np, nf, 'pvvar NPV', abs(pvvar([-1000 500 500 500], 0.1) - 243.43) < 0.01);
[np, nf] = check(np, nf, 'irr', abs(irr([-100 110]) - 0.10) < 1e-8);
[np, nf] = check(np, nf, 'payper loan payment', abs(payper(0.01, 12, 1000) - 88.85) < 0.01);

%% Machine design
life = bearing_life(10000, 1000, 'ball', 1000);   % C = 10 kN, P = 1 kN, 1000 rpm
[np, nf] = check(np, nf, 'bearing_life: L10 = (C/P)^3 = 1000 million rev', abs(life.L10 - 1000) < 1e-9 && abs(life.hours - 16667) < 1);

figure; pie([30 50 20]); title('pie')
fprintf('\n%d PASS, %d FAIL\n', np, nf);

function [np, nf] = check(np, nf, name, ok)
    if ok
        fprintf('PASS  %s\n', name); np = np + 1;
    else
        fprintf('FAIL  %s\n', name); nf = nf + 1;
    end
end
