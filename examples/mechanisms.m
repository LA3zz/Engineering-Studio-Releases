%% MECHANISMS: LINKAGE MOTION AND FORCES
% The same analysis is in a window with animation, traces and graphs:
% APPS > Mechanisms. This script uses the linkage command.

%% Four-bar crank-rocker with a coupler point
R = linkage('fourbar', [1 0.3 0.9 0.8], 'Speed', '60 rpm', 'Coupler', [0.45 40]);
disp(R.message)
figure
subplot(2, 1, 1)
plot(R.C_pos(:, 1), R.C_pos(:, 2), 'LineWidth', 1.5); axis equal; grid on
title('Coupler curve of point C'); xlabel('x (m)'); ylabel('y (m)')
subplot(2, 1, 2)
plot(R.theta, R.rocker_omega, R.theta, R.rocker_alpha / 10); grid on
legend('\omega_4 (rad/s)', '\alpha_4 / 10 (rad/s^2)')
xlabel('crank angle (deg)'); title('Rocker velocity and acceleration')

%% Slider-crank: piston motion and the torque to drive it
S = linkage('slidercrank', [0.05 0.2], 'Speed', '1500 rpm', 'Mass', 3, 'Theta', 0);
figure
subplot(2, 1, 1)
plot(S.theta, S.B_vel(:, 1)); grid on
title('Piston velocity'); xlabel('crank angle (deg)'); ylabel('m/s')
subplot(2, 1, 2)
plot(S.theta, S.torque); grid on
title('Input torque from inertia'); xlabel('crank angle (deg)'); ylabel('N m')
stroke = max(S.B_pos(:, 1)) - min(S.B_pos(:, 1));
fprintf('Stroke: %.1f mm (twice the crank)\n', 1000 * stroke)

%% Six-bars
W = linkage('watt');
fprintf('Watt six-bar output swings %.1f degrees\n', max(W.output_angle) - min(W.output_angle))

%% Gears: a planetary train with a fixed ring
P = linkage('planetary', [0.1 0.05], 'Speed', '600 rpm');
disp(P.message)
fprintf('Arm / sun speed: %.4f (sun / (sun + ring) = 1/3)\n', P.arm_omega(1) / P.sun_omega(1))
G = linkage('gearedfivebar');
figure
plot(G.C_pos(:, 1), G.C_pos(:, 2), 'LineWidth', 1.5); axis equal; grid on
title('Geared five-bar: path of C over two crank turns')

%% Cams: rise, dwell, return, dwell with a roller follower
C = camdesign({'rise', 0.02, 120, 'cycloidal'; 'dwell', 0, 60, ''; ...
               'fall', 0.02, 120, '345'; 'dwell', 0, 60, ''}, ...
              'Base', 0.05, 'Roller', 0.01, 'Speed', '300 rpm', ...
              'Mass', 0.5, 'Spring', 2000, 'Preload', 20);
figure
subplot(2, 2, 1); plot(C.theta, 1000 * C.s); grid on; title('Displacement (mm)')
subplot(2, 2, 2); plot(C.theta, C.a); grid on; title('Acceleration (m/s^2)')
subplot(2, 2, 3); plot(C.theta, C.pressure); grid on; title('Pressure angle (deg)')
subplot(2, 2, 4); plot(C.profile(:, 1), C.profile(:, 2)); axis equal; grid on
title('Cam profile')
fprintf('Max pressure angle %.1f deg, contact force %.1f to %.1f N\n', ...
        C.max_pressure, min(C.force), max(C.force))

%% Rocking (oscillating) roller follower: 20 degree swing of a 100 mm arm
K = camdesign({'rise', 20, 120; 'dwell', 0, 60; 'fall', 20, 120; 'dwell', 0, 60}, ...
              'Follower', 'oscillating', 'Base', 0.04, 'Pivot', 0.12, 'Arm', 0.1);
fprintf('Arm swing %.1f deg, max pressure angle %.1f deg\n', ...
        max(K.s) * 180 / pi, K.max_pressure)

%% Friction and helical gears
F0 = linkage('slidercrank', [0.1 0.3], 'Mass', 3, 'Speed', '600 rpm');
F1 = linkage('slidercrank', [0.1 0.3], 'Mass', 3, 'Speed', '600 rpm', ...
             'Friction', 0.15, 'PinRadius', 0.01);
fprintf('Mean friction loss %.2f W\n', mean(F1.friction_loss))
G = gearforces('helical', 'Power', '5 kW', 'Speed', '1450 rpm', 'Diameter', 0.08, ...
               'HelixAngle', 25);
B = gearforces('bevel', 'Torque', 100, 'Diameter', 0.08, 'Teeth', [15 45]);
fprintf('Helical: Wt %.0f N, Wr %.0f N, Wa %.0f N\n', G.Wt, G.Wr, G.Wa)
fprintf('Bevel pinion: Wt %.0f N, Wr %.0f N, Wa %.0f N\n', B.Wt, B.Wr, B.Wa)

%% Self-checks
assert(abs(max(K.s) - 20 * pi / 180) < 1e-12)
assert(all(F1.friction_loss >= 0) && all(F0.friction_loss == 0))
assert(abs(G.Wa - G.Wt * tand(25)) < 1e-9)
assert(R.full_turn && abs(stroke - 0.1) < 1e-9)
assert(abs(R.crank_omega(1) - 2 * pi) < 1e-9)
assert(abs(P.arm_omega(1) / P.sun_omega(1) - 1/3) < 1e-9)
assert(abs(max(C.s) - 0.02) < 1e-12 && min(C.force) > 0)
disp('Mechanism checks passed.')
