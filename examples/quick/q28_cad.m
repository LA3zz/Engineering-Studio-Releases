%% QUICK TEST 28: 3-D modelling (CAD) and the materials library
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Primitives, booleans and mass properties
b = cadbox(100, 60, 20, 'Material', 'aluminium');
p = cadcut(b, cadcylinder(10, 20, 'Origin', [50 30 0]));
check('volume of a plate with a hole', abs(p.Volume - (120000 - pi*2000)) < 1e-6);
check('mass from the density 2700', abs(p.Mass - 2700*p.Volume*1e-9) < 1e-12);
M = cadmass(b);
check('box inertia m(b^2+c^2)/12', abs(M.inertia(1,1) - M.mass*(0.06^2+0.02^2)/12) < 1e-12);
check('centroid at the middle', norm(M.centroid - [0.05 0.03 0.01]) < 1e-12);
s = cadsphere(10); S = cadmass(s);
check('sphere I = 2/5 m r^2', abs(S.inertia(3,3) - 0.4*S.mass*0.01^2) < 1e-6*S.inertia(3,3));

%% Sketches, extrude and revolve
e = cadextrude(cadrect(40, 20, 'Holes', {[0 0 5]}), 10);
check('extruded rectangle with a hole', abs(e.Volume - (8000 - 250*pi)) < 1e-6);
r = cadrevolve(cadrect(10, 30, 'Centre', [15 15], 'Plane', 'XZ'), 360, 'Axis', [0 0 1]);
check('revolved tube', abs(r.Volume - pi*300*30) < 1e-6);
pr = cadprofile({[0 0], 'line', [40 0], 'arc', [50 10], [40 20], 'line', [0 20]});
F = cadfaces(pr);
check('profile with an arc: area', abs(F.area - (800 + 50*pi)) < 1e-6);

%% Features
E = cadedges(b);
c = cadchamfer(b, 2, 1);
check('chamfer removes 2 mm^2 times the edge length', abs(c.Volume - (120000 - 2*E.length(1))) < 1e-6);
f = cadfillet(b, 3, 1);
check('fillet removes (9 - 9 pi/4) times the length', abs(f.Volume - (120000 - (9 - 9*pi/4)*E.length(1))) < 1e-3);
cube = cadbox(50, 50, 50); FF = cadfaces(cube);
top = find(FF.normal(:,3) > 0.5);
sh = cadshell(cube, 2, top);
check('shell 2 mm open at the top', abs(sh.Volume - (50^3 - 46*46*48)) < 1e-6);
mi = cadmirror(cadbox(10, 10, 10, 'Origin', [5 0 0]), 'Normal', [1 0 0], 'Keep', true);
check('mirror and keep doubles the volume', abs(mi.Volume - 2000) < 1e-6);

%% Files and the materials library
f = fullfile(tempdir, 'q28_part.step');
cadwrite(p, f); q = cadread(f);
check('STEP round trip keeps the volume', abs(q.Volume - p.Volume) < 1e-6);
delete(f);
A = matprops('al7075');
check('7075 density 2810', A.rho == 2810);
p.Material = 'steel';
check('changing the material changes the mass', abs(p.Mass - 7850*p.Volume*1e-9) < 1e-12);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
