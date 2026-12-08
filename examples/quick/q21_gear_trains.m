%% QUICK TEST 21: gear trains (ratio designer, compound, planetary, differential)
% Run with F5. Every line prints PASS or FAIL.
% The same designs are in APPS > Gears (arrow) > Gear Trains.
clear   % start fresh: an old variable named like a function would hide it

%% Ratio designer: tooth counts for 17.3 : 1 in two stages
S = gearratio(17.3, 'Stages', 2, 'Count', 5);
z = S.teeth{1};
check('best two-stage train within 0.002 %', abs(S.error(1)) < 2e-5);
check('its ratio is the product of the stages', ...
      abs(prod(z(:, 2) ./ z(:, 1)) - S.ratio(1)) < 1e-12);
R = gearratio(17.3, 'Stages', 2, 'Reverted', true);
zr = R.teeth{1};
check('reverted: both stages have one centre distance', sum(zr(1, :)) == sum(zr(2, :)));

%% Compound train: speeds, torques and efficiency
T = geartrain([20 60; 18 54], 'Speed', '1500 rpm', 'Torque', 10, 'Efficiency', 0.98);
check('ratio 3 x 3 = 9', abs(T.ratio - 9) < 1e-12);
check('two external meshes: same direction', T.direction == 1);
check('output torque 10 x 9 x 0.98^2', abs(T.torques(end) - 10 * 9 * 0.98^2) < 1e-9);

%% Planetary set: 24-tooth sun, 72-tooth ring, 4 planets
P = planetary(24, 72, 'Planets', 4, 'Fixed', 'ring', 'Input', 'sun', 'Speed', '1000 rpm');
check('ring held, sun in, carrier out: 1 + 72/24 = 4', abs(P.ratio - 4) < 1e-12);
check('planets assemble and clear', P.assembles && P.clear);
O = planetary(24, 72, 'Fixed', 'sun', 'Input', 'carrier');
check('sun held, carrier in: overdrive 0.75', abs(O.ratio - 0.75) < 1e-12);
B = planetary(24, 72, 'Fixed', 'carrier', 'Input', 'sun');
check('carrier held: reverse -3', abs(B.ratio + 3) < 1e-12);

%% Differential in a 10 m turn, 1.5 m track
D = differential(3500, 'FinalDrive', 3.5, 'Radius', 10, 'Track', 1.5);
check('case at the mean of the wheels', abs((D.left_rpm + D.right_rpm) / 2 - D.case_rpm) < 1e-9);
check('inner / outer = 9.25 / 10.75', abs(D.left_rpm / D.right_rpm - 9.25 / 10.75) < 1e-12);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
