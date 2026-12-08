%% QUICK TEST 23: gear mesh spectrum, shafts and bearings
% Run with F5. Every line prints PASS or FAIL.
% The same designs are in APPS > Gears (arrow) > Gear Trains, pages Mesh spectrum and
% Shaft and bearings.
clear   % start fresh: an old variable named like a function would hide it

%% Mesh frequency and sidebands of a 20 / 47 pair at 1500 rpm
S = gearspectrum(20, 47, '1500 rpm', 'ModPinion', 0.2, 'ModGear', 0, 'Noise', 0);
check('pinion 25 Hz, mesh 500 Hz', S.f1 == 25 && S.mesh == 500);
check('20 and 47 share no factor: 1 assembly phase', S.phases == 1);
check('hunting tooth 500 / (20 x 47) Hz', abs(S.hunting - 500 / 940) < 1e-12);
[~, i] = max(S.amplitude);
check('the tallest line is the mesh', abs(S.freq(i) - 500) < 1);
[~, j] = min(abs(S.freq - 525));
check('sideband at 525 Hz is m / 2 = 0.1', abs(S.amplitude(j) - 0.1) < 0.005);
figure
plot(S.freq, S.amplitude); xlim([0 1600]); grid on
xlabel('Frequency (Hz)'); ylabel('Amplitude'); title('Gear mesh spectrum')

%% A shaft on two bearings, 300 mm apart, with two gears
L = shaftloads(0.3, [0.1 -2000 730; 0.2 800 0]);
check('vertical reactions balance the loads', abs(L.R1(1) + L.R2(1) + 1200) < 1e-9);
check('moments about the left bearing balance', ...
      abs(L.R2(1) * 0.3 - (-2000 * 0.1 + 800 * 0.2)) < 1e-9);
check('largest moment 117 N*m at the first gear', ...
      abs(L.max_moment - 116.95) < 0.05 && abs(L.at - 0.1) < 0.002);

%% DE-Goodman diameter and the bearings
D = shaftsize(L.max_moment, 150);
check('diameter about 25.7 mm', abs(D.d * 1000 - 25.67) < 0.05);
check('standard 30 mm is safer than asked', D.standard == 0.03 && D.n_standard > 1.5);
B = bearingpick(2000, 500, 'Speed', '1000 rpm', 'Life', 20000, 'MinBore', 30);
check('a 35 mm bore bearing', B.bore == 35);
check('it lasts the 20000 hours', B.life_hours >= 20000);
check('life by hand: (C10 / P)^3 / (60 n) x 1e6', ...
      abs(bearinglife(25.5e3, 2550, 1000) - 1e9 / 60000) < 1e-6);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
