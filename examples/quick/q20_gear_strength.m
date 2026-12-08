%% QUICK TEST 20: gear strength (AGMA, Lewis) and geometry checks
% Run with F5. Every line prints PASS or FAIL.
% The same rating is in APPS > Gears (arrow) > 3-D Gears, tab Strength.
clear   % start fresh: an old variable named like a function would hide it

%% Shigley example 14-4: 17 / 52 teeth, 10 teeth per inch, 1.5 in face, 4 hp at 1800 rpm
R = gearrating('spur', 'Teeth', [17 52], 'Module', 0.00254, 'Face', 0.0381, ...
               'Power', '4 hp', 'Speed', '1800 rpm', 'J', [0.30 0.40], 'Reliability', 0.9);
psi = 6894.757;
check('tangential load 164.8 lbf', abs(R.Wt / 4.44822 - 164.8) < 0.5);
check('dynamic factor Kv 1.377', abs(R.Kv - 1.377) < 0.01);
check('load distribution KH 1.22', abs(R.KH - 1.22) < 0.002);
check('pinion bending stress 6417 psi', abs(R.pinion.bending / psi - 6417) < 65);
check('pinion contact stress 70 360 psi', abs(R.pinion.contact / psi - 70360) < 700);
check('safety factor SF = St YN / (KR sigma)', ...
      abs(R.pinion.SF - R.pinion.St * R.pinion.YN / (R.KR * R.pinion.bending)) < 1e-9);
check('the gear flanks wear first', strcmp(R.weakest, 'gear wear'));

%% Twice the power: bending doubles, contact grows by sqrt(2)
R2 = gearrating('spur', 'Teeth', [17 52], 'Module', 0.00254, 'Face', 0.0381, ...
                'Power', '8 hp', 'Speed', '1800 rpm', 'J', [0.30 0.40], 'Reliability', 0.9);
check('bending scales with the load', abs(R2.pinion.bending / R.pinion.bending - 2) < 1e-9);
check('contact scales with sqrt(load)', ...
      abs(R2.pinion.contact / R.pinion.contact - sqrt(2)) < 1e-9);

%% Helical teeth share the load: lower contact stress
S = gearrating('spur', 'Teeth', [20 60], 'Module', 0.003, 'Face', 0.036, 'Torque', 100, ...
               'Speed', '1000 rpm');
H = gearrating('helical', 'Teeth', [20 60], 'Module', 0.003, 'Face', 0.036, 'Helix', 20, ...
               'Torque', 100, 'Speed', '1000 rpm');
check('helical: lower contact stress', H.pinion.contact < S.pinion.contact);

%% Geometry checks
C = gearcheck('spur', 'Teeth', [20 50], 'Module', 0.003);
check('20 / 50 teeth pass every check', C.passed);
B = gearcheck('spur', 'Teeth', [13 100], 'Module', 0.003);
check('13 / 100 teeth: tip interference found', ~B.passed);
disp([B.name, num2cell(B.ok)])

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
