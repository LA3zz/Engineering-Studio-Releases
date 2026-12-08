%% QUICK TEST 17: cam design - motion laws, smallest base circle, contact stress, export
% Run with F5. Figures open; every line prints PASS or FAIL.
% The same cams can be drawn and animated in APPS > Cam Designer (Design and
% Manufacturing boxes).
clear   % start fresh: an old variable named like a function would hide it

%% Modified trapezoid and modified sine: textbook peak values
prog = {'rise', 0.02, 120, 'modtrap'; 'dwell', 0, 60, ''; 'fall', 0.02, 120, 'modsine'; 'dwell', 0, 60, ''};
C = camdesign(prog, 'Base', 0.05, 'Roller', 0.01, 'Speed', '60 rpm', 'Points', 3600);
beta = 120 * pi / 180;  w = 2 * pi;  h = 0.02;
up = C.theta <= 120;  down = C.theta >= 180 & C.theta <= 300;
check('modtrap peak acceleration = 4.888 h w^2 / beta^2', abs(max(abs(C.a(up))) / (h * w^2 / beta^2) - 4.888) < 0.01);
check('modsine peak velocity = 1.76 h w / beta', abs(max(abs(C.v(down))) / (h * w / beta) - 1.7596) < 0.005);
check('lift reached', abs(max(C.s) - 0.02) < 1e-12);

%% A hand-shaped (spline) rise through two points
sp = {{'rise', 0.02, 180, 'spline', [0.3 0.2; 0.7 0.9]}, {'fall', 0.02, 180, 'cycloidal'}};
S = camdesign(sp, 'Points', 3600);
check('spline passes through its points', abs(interp1(S.theta, S.s, 54) - 0.004) < 1e-9 && abs(interp1(S.theta, S.s, 126) - 0.018) < 1e-9);
check('spline never goes back', isempty(S.warnings));
figure
plot(C.theta, C.a, S.theta, S.a); grid on; legend('modtrap / modsine', 'spline / cycloidal')
xlabel('Cam angle (deg)'); ylabel('a (m/s^2)'); title('Cam laws')

%% The smallest base circle for a 25 degree pressure angle
[rb, B] = cambase(prog, 'Roller', 0.01, 'MaxPressure', 25);
check('cambase sits on the limit', abs(B.max_pressure - 25) < 0.05);
small = camdesign(prog, 'Base', 0.98 * rb, 'Roller', 0.01);
check('a smaller base circle breaks the limit', small.max_pressure > 25);

%% Hertz contact stress on the base circle (hand value)
T = camstress(prog, 'Base', 0.04, 'Roller', 0.01, 'Spring', 10000, 'Preload', 200, 'Width', 0.015);
Es = 207e9 / (2 * (1 - 0.3^2));  Rs = 0.04 * 0.01 / 0.05;
hand = sqrt(200 * Es / (pi * 0.015 * Rs));
check('Hertz stress on the base circle', abs(interp1(T.theta, T.p, 330) / hand - 1) < 1e-3);
check('hardened steel: no pitting expected', isinf(T.hours));
bronze = camstress(prog, 'Base', 0.04, 'Roller', 0.01, 'Spring', 10000, 'Preload', 200, 'Width', 0.002, 'CamMaterial', 'bronze', 'FollowerMaterial', 'bronze');
check('narrow bronze cam: a finite life and a warning', isfinite(bronze.hours) && ~isempty(bronze.warnings));

%% Files to make the cam
d = tempname;  mkdir(d);
camexport(fullfile(d, 'cam.dxf'), prog, 'Bore', 0.02, 'Cutter', 0.005);
camexport(fullfile(d, 'cam.stl'), prog, 'Thickness', 0.012, 'Bore', 0.02);
camexport(fullfile(d, 'cam.csv'), prog, 'Step', 5);
tab = readmatrix(fullfile(d, 'cam.csv'));
check('DXF and STL written', exist(fullfile(d, 'cam.dxf'), 'file') == 2 && exist(fullfile(d, 'cam.stl'), 'file') == 2);
check('point table every 5 degrees', size(tab, 1) == 73 && tab(end, 1) == 360);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
