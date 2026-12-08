%% QUICK TEST 22: worm drives and non-circular gears
% Run with F5. Every line prints PASS or FAIL.
% The same designs are in APPS > Gears (arrow) > Gear Trains, pages Worm drive and
% Non-circular gears.
clear   % start fresh: an old variable named like a function would hide it

%% Shigley example 13-10: 2-start worm, 30 teeth, P = 6 /in, worm 2 in, 1200 rpm
m = 0.0254 / 6;
W = wormdrive(2, 30, m, 'WormDiameter', 0.0508, 'Speed', '1200 rpm', ...
              'PressureAngle', 14.5, 'Friction', 0.025, 'Torque', 100);
check('lead angle 9.46 deg', abs(W.lead_angle - 9.46) < 0.01);
check('sliding speed 637 ft/min', abs(W.sliding_speed * 196.85 - 637) < 1);
check('efficiency 86.2 %', abs(W.efficiency - 0.862) < 1e-3);
check('power out = power in x efficiency', ...
      abs(W.power_in * W.efficiency - W.wheel_torque * W.wheel_rpm * pi / 30) < 1e-6);
check('9.5 deg lead: not self-locking', ~W.self_locking);

%% A single-start worm with a small lead angle holds its load
L = wormdrive(1, 40, 0.004, 'WormDiameter', 0.05, 'Torque', 200);
check('single start, 4.6 deg lead: self-locking', L.self_locking);
check('and less efficient', L.efficiency < W.efficiency);

%% Elliptical gears on their foci
G = noncircular('ellipse', 'A', 0.05, 'E', 0.3);
check('centre distance = major axis', abs(G.C - 0.1) < 1e-9);
check('slowest ratio (1 - e) / (1 + e)', abs(min(G.ratio) - 0.7 / 1.3) < 1e-6);
check('fastest ratio (1 + e) / (1 - e)', abs(max(G.ratio) - 1.3 / 0.7) < 1e-5);
check('the mate turns once per turn', abs(G.theta2(end) - 2 * pi) < 1e-9);
figure
plot(G.theta1 * 180 / pi, G.ratio); grid on
xlabel('Driver angle (deg)'); ylabel('Mate speed / driver speed')
title('Elliptical gears, e = 0.3')

%% A 2-lobe oval driving a 4-lobe mate: half a turn per driver turn
O = noncircular('oval', 'A', 0.04, 'E', 0.1, 'Lobes', 2, 'Turns', 0.5);
check('twice the teeth on the mate', O.teeth(2) == 2 * O.teeth(1));

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
