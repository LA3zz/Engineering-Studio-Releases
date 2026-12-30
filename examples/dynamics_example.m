%% Dynamics: a worked tour (projectiles, linked bodies, a car, a crash)
% Run with F5, or section by section with Ctrl+Enter. The same things can be done in the
% Dynamics window (APPS > Dynamics), which also has 20 challenges to try them on.
% Help: doc dynamics, or help <command>.
clear

%% 1. A golf shot: drag, backspin lift and a slice from sidespin
R = projectile('golf', 'Speed', 70, 'Angle', 12, 'Backspin', 3000, 'Sidespin', -400);
fprintf('Golf: carry %.1f m, apex %.1f m, lands %.1f m to the side\n', R.carry, R.apex, R.y(end));
figure
plot(R.x, R.z); grid on; axis equal
xlabel('distance (m)'); ylabel('height (m)'); title('Golf shot from the side')

%% 2. Aim at a target 30 m away and 2.4 m up (the crossbar), and the longest throw
S = projaim('football', [30 0 2.4], 'Speed', 25);
fprintf('Football: kick at %.1f or %.1f degrees\n', S.angle(1), S.angle(2));
B = projbest('shotput', 'Speed', 13, 'Height', 2);
fprintf('Shot put: the longest throw is at %.1f degrees\n', B.angle);

%% 3. A pendulum on MuJoCo: its period against the textbook
M = dynmodel('Name', 'pendulum');
M = dynbody(M, 'bob', 'sphere', 'Size', 0.05, 'Mass', 1, 'Pos', [0 0 -1]);
M = dynjoint(M, 'pin', 'hinge', 'world', 'bob', 'Anchor', [0 0 0], 'Axis', [0 1 0], ...
             'Initial', 0.1);
P = dynsim(M, 'Time', 6);
q = P.joints.pin.q;
up = find(q(1:end-1) > 0 & q(2:end) <= 0);              % crossing zero, going down
T = mean(diff(P.t(up)));
fprintf('Pendulum: period %.4f s (textbook %.4f s)\n', T, 2*pi*sqrt(1/9.81));

%% 4. A saved model: the double pendulum from examples/models/dynamics
D = dynread('models/dynamics/double_pendulum.dyn.json');   % next to this script
E = dynsim(D, 'Time', 4);
figure
plot(E.t, E.kinetic + E.potential); grid on
xlabel('t (s)'); ylabel('energy (J)'); title('Double pendulum: the energy stays the same')

%% 5. A car through the double lane change (the quick bicycle model)
V = vehicle('small car', 'lane_change', 'Speed', 80/3.6, 'Model', 'bicycle');
fprintf('Lane change: %.2f m off the path at most, %.2f g sideways\n', ...
        V.metrics.max_path_error, V.metrics.max_ay/9.81);
figure
plot(V.x, V.y); grid on; axis equal; xlabel('x (m)'); ylabel('y (m)'); title('Lane change')

%% 6. A crash into a wall at 56 km/h (an estimate from a lumped-mass model)
C = crash('small car', 'wall', 'Speed', 56/3.6);
fprintf('Crash: peak %.1f g, crush %.0f mm, HIC15 %.0f\n', C.metrics.peak_decel_g, ...
        1000*C.metrics.max_crush, C.metrics.hic15);
figure
plot(C.t*1000, -C.a/9.81); grid on; xlabel('t (ms)'); ylabel('deceleration (g)')
title('Crash pulse')
