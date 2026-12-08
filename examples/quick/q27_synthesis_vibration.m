%% QUICK TEST 27: linkage synthesis and vibration measurement
% Run with F5. Every line prints PASS or FAIL.
% The same in APPS > Mechanisms > Synthesis... and Vibrations > Machine Condition...
clear   % start fresh: an old variable named like a function would hide it

%% Function generator: y = log10(x), x 1..10, crank 15..105, rocker 105..195 deg
S = fgsynth(@(x) log10(x), [1 10], [15 105], [105 195]);
check('three Chebyshev precision points', numel(S.x_points) == 3);
check('error zero at the precision points', max(abs(interp1(S.x, S.error, S.x_points))) < 1e-4);
check('max error under 2 % of the range', S.max_error < 0.02);
T = fgsynth('log10(x)', [1 10], [15 105], [105 195]);
check('text function = handle', abs(T.max_error - S.max_error) < 1e-12);

%% Motion generator: three coupler positions
M = motionsynth([0 0; -0.5 0.4; -1 0.4], [0 20 45], [60 100], [30 40]);
check('passes the three positions', M.position_error < 1e-6);
check('no branch defect, in order', ~M.branch_defect && M.order_ok);
R = linkage('fourbar', [M.d M.a M.b M.c]);
check('the crank turns fully', R.full_turn);

%% Vibration measurement: 4 mm/s RMS at 50 Hz, as acceleration
fs = 10000; t = (0:1/fs:2-1/fs)';
a = 4e-3*sqrt(2)*2*pi*50*cos(2*pi*50*t);
V = vibmeasure(a, fs, 'RPM', 3000, 'Machine', 'class II');
check('velocity RMS 4.0 mm/s', abs(V.v_rms - 4) < 0.08);
check('ISO 10816 class II zone C', strcmp(V.zone, 'C'));
check('1X dominates', V.orders.x1 > 10 * V.orders.x2);
[z, txt] = isozone(1.0, 'group 2 rigid');
check('1 mm/s on a rigid group 2 machine is zone A', strcmp(z, 'A'));

%% Bearing defect frequencies (9 balls, 7.94 / 39.04 mm, 1800 rpm)
B = bearingfreq(9, 7.94, 39.04, 1800);
check('BPFO 107.5 Hz', abs(B.BPFO - 107.54) < 0.05);
check('BPFO + BPFI = n * shaft', abs(B.BPFO + B.BPFI - 9 * 30) < 1e-9);
[f, A] = envspectrum(a, fs, [100 400]);
check('envelope spectrum returned', numel(f) == numel(A) && numel(f) > 10);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
