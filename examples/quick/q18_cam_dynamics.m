%% QUICK TEST 18: cam follower dynamics - elastic follower, jump, polydyne, valve trains
% Run with F5. Figures open; every line prints PASS or FAIL.
% The same runs are in APPS > Cam Designer, box "Follower dynamics".
clear   % start fresh: an old variable named like a function would hide it

%% A slow cam: the elastic follower moves with the cam
prog = {'rise', 0.008, 100, 'poly9'; 'dwell', 0, 40, ''; 'fall', 0.008, 100, 'poly9'; 'dwell', 0, 120, ''};
opts = {'Mass', 0.3, 'Spring', 1e5, 'Preload', 300, 'Stiffness', 2e6, 'Damping', 0.05};
D = camdynamics(prog, opts{:}, 'Speed', '1000 rpm', 'Turns', 4);
check('natural frequency sqrt((kt + ks) / m) / 2 pi', abs(D.fn - sqrt(2.1e6 / 0.3) / (2 * pi)) < 1e-9);
check('stays on the cam at 1000 rpm', ~D.jump);
check('follows the cam within 0.1 mm', D.deviation < 1e-4);

%% Too fast for the spring: the follower jumps
J = camdynamics(prog, opts{:}, 'Speed', '6000 rpm', 'Turns', 2);
check('jumps at 6000 rpm', J.jump && max(J.gap) > 1e-4 && ~isempty(J.warnings));
check('no pull while apart', all(J.force(J.gap > 0) == 0));

%% Polydyne: the cam shaped for 1000 rpm leaves almost no vibration
P = camdynamics(prog, opts{:}, 'Speed', '1000 rpm', 'Turns', 4, 'Polydyne', true);
check('polydyne: residual vibration 20 times smaller', P.residual < D.residual / 20);
C = camdesign(prog, opts{:}, 'Speed', '1000 rpm', 'Polydyne', true);
check('polydyne cam rises a little more than the follower', max(C.s) > 0.008);
figure
plot(D.theta, 1000 * (D.x - D.s * 2e6 / 2.1e6), P.theta, 1000 * (P.x - interp1(D.theta, D.s, P.theta) * 2e6 / 2.1e6)); grid on
legend('ordinary cam', 'polydyne cam'); xlabel('Cam angle (deg)'); ylabel('follower - cam (mm)')
title('Vibration of the elastic follower')

%% An engine valve train (pushrod and rocker arm)
V = valvetrain('pushrod');
W = camdynamics(V.program, V.options{:}, 'Turns', 2);
check('valve train stays on the cam at its rated speed', ~W.jump);
check('cam turns at half the engine speed', abs(V.cam_rpm - V.engine_rpm / 2) < 1e-9);
[~, sys] = camdynamics(V.program, V.options{:}, 'Turns', 1);
check('the vibration model', strcmp(class(sys), 'VibrationModel'));

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
