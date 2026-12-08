%% MACHINES IN 3-D: SPATIAL LINKAGES, GEARS, BARREL CAMS AND COLLISIONS
% The same analyses are in APPS > Machines (switch app at the top, 2-D / 3-D toggle).
% Ready models to open there are in examples/models (mechanisms, gears, cams,
% collisions): double-click one in Current Folder.
clear   % start fresh: an old variable named like a function would hide it

%% Hooke's joint: the output shaft does not turn evenly
R = linkage3d('hooke', 'Beta', 30, 'Speed', '600 rpm');
figure
plot(R.theta, R.out_rate, 'LineWidth', 1.5); grid on
xlabel('input angle (deg)'); ylabel('output speed (rad/s)')
title('Hooke''s joint at 30 deg: output speed over one turn')
fprintf('Output speed: %.1f to %.1f rad/s (input %.1f rad/s)\n', ...
        min(R.out_rate), max(R.out_rate), 600 * 2 * pi / 60)

%% Helical gear pair: size it and check the ratios
G = gearpair('helical', 'Teeth', [20 40], 'Module', 0.002, 'Helix', 20);
fprintf('Ratio %.2f, centre distance %.2f mm\n', G.ratio, G.centre_distance * 1e3)
fprintf('Contact ratio %.2f, overlap ratio %.2f, total %.2f\n', ...
        G.contact_ratio, G.overlap_ratio, G.total_ratio)

%% Mesh stiffness of a spur pair over one mesh cycle
K = meshstiffness('spur', 'Teeth', [20 40], 'Module', 0.003, 'Face', 0.02, 'Torque', 100);
figure
subplot(2, 1, 1)
plot(K.s, K.k / 1e6, 'LineWidth', 1.5); grid on
ylabel('k (N/um)'); title('Mesh stiffness: one and two tooth pairs in contact')
subplot(2, 1, 2)
plot(K.s, K.ste * 1e6, 'LineWidth', 1.5); grid on
xlabel('position along the line of action'); ylabel('STE (um)')
title('Static transmission error')

%% Gear dynamics: dynamic tooth force at 1500 rpm
D = geardynamics('spur', 'Teeth', [20 40], 'Speed', '1500 rpm', 'Torque', 60, ...
                 'Inertia', 0.02);
figure
plot(D.t * 1e3, D.force, 'LineWidth', 1.2); grid on
xlabel('time (ms)'); ylabel('tooth force (N)')
title(sprintf('Dynamic factor Kv = %.2f, mesh frequency %.0f Hz', D.kv, D.f_mesh))

%% Barrel cam: follower motion along the camshaft
C = barrelcam({'rise', 0.03, 120; 'dwell', 0, 60; 'fall', 0.03, 120; 'dwell', 0, 60}, ...
              'Radius', 0.08, 'Type', 'groove');
figure
subplot(2, 1, 1)
plot(C.theta, C.s * 1e3, 'LineWidth', 1.5); grid on
ylabel('s (mm)'); title('Barrel cam: follower displacement')
subplot(2, 1, 2)
plot(C.theta, C.pressure, C.theta, C.pressure_in, C.theta, C.pressure_out); grid on
xlabel('cam angle (deg)'); ylabel('pressure angle (deg)')
legend('mean radius', 'groove bottom', 'outside')
fprintf('Largest pressure angle %.1f deg\n', C.max_pressure)

%% Collisions: a pile of spheres and boxes settling in a bin
H = collisions('pile', 'Count', 60, 'Time', 1.5);
figure
plot(H.t, H.energy, H.t, H.kinetic, 'LineWidth', 1.5); grid on
xlabel('time (s)'); ylabel('energy (J)'); legend('total', 'kinetic')
title(sprintf('%d bodies, %d impacts', numel(H.names), H.impacts))
