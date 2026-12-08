%% MECHANISMS: LINKAGE MOTION AND FORCES
% The same analysis is in a window with animation, traces and graphs:
% APPS > Mechanisms. This script uses the linkage command.
clear   % start fresh: an old variable named like a function would hide it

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

%% Cam design: smallest base circle, contact stress, files to make it
prog = {'rise', 0.02, 120, 'modtrap'; 'dwell', 0, 60, ''; 'fall', 0.02, 120, 'modsine'; ...
        'dwell', 0, 60, ''};
[rb, D] = cambase(prog, 'Roller', 0.01, 'MaxPressure', 30);
S = camstress(prog, 'Base', rb, 'Roller', 0.01, 'Speed', '300 rpm', 'Mass', 0.5, ...
              'Spring', 2000, 'Preload', 20, 'Width', 0.012, 'CamMaterial', 'nodular cast iron');
fprintf('Smallest base circle %.1f mm; contact stress %.0f MPa, life %g h\n', ...
        rb * 1000, S.p_max / 1e6, S.hours)
figure
plot(S.theta, S.p / 1e6); grid on; xlabel('Cam angle (deg)'); ylabel('MPa')
title('Hertz contact stress')
camexport(fullfile(tempdir, 'cam_example.dxf'), prog, 'Base', rb, 'Roller', 0.01, ...
          'Bore', 0.015, 'Cutter', 0.006);   % outline, cutter path and bore for CAM

%% Follower dynamics: an engine valve train, its float speed and a polydyne cam
V = valvetrain('bucket');
D = camdynamics(V.program, V.options{:}, 'FloatSpeed', true);
fprintf('%s: %.0f Hz, residual %.3g mm, floats at %.0f engine rpm\n', V.title, ...
        D.fn, D.residual * 1000, 2 * D.float_rpm)
figure
plot(D.theta, D.force); grid on; xlabel('Cam angle (deg)'); ylabel('N')
title('Contact force of the elastic valve train')

%% Indexing: a 6-slot Geneva wheel against a modified-sine cam indexer
GW = geneva(6, 0.05, 'Speed', '60 rpm', 'Inertia', 0.05);
IX = indexcam(6, GW.index_angle, 'Law', 'modsine', 'Speed', '60 rpm', 'Inertia', 0.05);
fprintf('Geneva: index %.0f deg, peak %.2f rad/s^2, driver torque %.2f N*m\n', ...
        GW.index_angle, GW.max_alpha, GW.max_torque)
fprintf('Cam indexer: peak %.2f rad/s^2, driver torque %.2f N*m\n', IX.max_alpha, IX.max_torque)
figure
plot(GW.theta, GW.accel, IX.theta, IX.accel); grid on; xlim([0 GW.index_angle])
legend('Geneva', 'modsine indexer'); xlabel('Driver angle (deg)'); ylabel('Acceleration ratio')
title('Indexing: Geneva wheel against a cam indexer')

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

%% Gear strength: AGMA rating and geometry checks of a 20 / 50 pair
GR = gearrating('spur', 'Teeth', [20 50], 'Module', 0.003, 'Face', 0.036, ...
                'Power', '5 kW', 'Speed', '1450 rpm', 'Hardness', [300 250]);
fprintf('Pinion bending %.0f MPa (SF %.2f), contact %.0f MPa (SH %.2f), weakest: %s\n', ...
        GR.pinion.bending / 1e6, GR.pinion.SF, GR.pinion.contact / 1e6, GR.pinion.SH, ...
        GR.weakest)
GC = gearcheck('spur', 'Teeth', [20 50], 'Module', 0.003);

%% Gear trains: a reverted 17.3 : 1 reducer and a 4 : 1 planetary set
GT = gearratio(17.3, 'Stages', 2, 'Reverted', true);
disp('Reverted reducer [driver driven] per stage:'); disp(GT.teeth{1})
PS = planetary(24, 72, 'Planets', 4, 'Fixed', 'ring', 'Input', 'sun', 'Speed', '1000 rpm');
fprintf('Planetary: carrier %.0f rpm, planets %.0f rpm\n', PS.speeds.carrier, PS.speeds.planet)

%% Worm drive and elliptical gears
WD = wormdrive(1, 40, 0.004, 'WormDiameter', 0.05, 'Speed', '1450 rpm', 'Torque', 200);
fprintf('Worm: efficiency %.1f %%, self-locking %d, oil %.0f C\n', 100 * WD.efficiency, ...
        WD.self_locking, WD.oil_temperature)
EG = noncircular('ellipse', 'A', 0.05, 'E', 0.3);
fprintf('Elliptical gears: speed ratio %.3f to %.3f\n', min(EG.ratio), max(EG.ratio))

%% Gear mesh spectrum, a shaft and its bearings
GS = gearspectrum(20, 47, '1500 rpm', 'Noise', 0);
fprintf('Mesh %.0f Hz, hunting tooth %.3f Hz\n', GS.mesh, GS.hunting)
SL = shaftloads(0.3, [0.1 -2000 730; 0.2 800 0]);
SD = shaftsize(SL.max_moment, 150);
SB = bearingpick(2000, 500, 'Speed', '1000 rpm', 'Life', 20000, 'MinBore', 30);
fprintf('Shaft: %.0f N*m, d %.1f mm, use %.0f mm; bearing %gx%gx%g, %.0f h\n', ...
        SL.max_moment, SD.d * 1e3, SD.standard * 1e3, SB.bore, SB.od, SB.width, ...
        SB.life_hours)

%% Linkage synthesis: a log10 function generator and a three-position linkage
FG = fgsynth(@(x) log10(x), [1 10], [15 105], [105 195]);
figure
plot(FG.x, FG.error); grid on; xlabel('x'); ylabel('y made - y wanted')
title(sprintf('log10 generator: %s, max error %.3g', FG.kind, FG.max_error))
MG = motionsynth([0 0; -0.5 0.4; -1 0.4], [0 20 45], [60 100], [30 40]);
RM = linkage('fourbar', [MG.d MG.a MG.b MG.c]);

%% Self-checks
assert(GS.mesh == 500 && SD.standard >= SD.d && SB.life_hours >= 20000)
assert(WD.self_locking && abs(EG.C - 0.1) < 1e-9)
assert(abs(PS.ratio - 4) < 1e-12 && PS.assembles)
assert(GC.passed && GR.pinion.SF > 1)
assert(abs(max(K.s) - 20 * pi / 180) < 1e-12)
assert(abs(GW.entry_accel - tan(pi / 6)) < 1e-9 && IX.max_accel < GW.max_accel)
assert(all(F1.friction_loss >= 0) && all(F0.friction_loss == 0))
assert(abs(G.Wa - G.Wt * tand(25)) < 1e-9)
assert(R.full_turn && abs(stroke - 0.1) < 1e-9)
assert(abs(R.crank_omega(1) - 2 * pi) < 1e-9)
assert(abs(P.arm_omega(1) / P.sun_omega(1) - 1/3) < 1e-9)
assert(abs(max(C.s) - 0.02) < 1e-12 && min(C.force) > 0)
assert(FG.max_error < 0.02 && MG.position_error < 1e-6 && RM.full_turn)
disp('Mechanism checks passed.')
