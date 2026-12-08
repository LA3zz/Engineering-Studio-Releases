%% QUICK TEST 30: CAD parts in the FEA, and multi-body files
% Run with F5. Every line prints PASS or FAIL.
% In CAD Studio the same things are on the Evaluate tab: Send to FEA, Send to Vibrations.
clear   % start fresh: an old variable named like a function would hide it

%% A CAD part as the FEA geometry
bar = cadbox(200, 20, 20, 'Material', 'steel');   % mm
F = cadfaces(bar);
x0 = F.index(F.normal(:,1) < -0.99);   % the end face at x = 0
x1 = F.index(F.normal(:,1) > 0.99);    % the end face at x = 200 mm
g = cadgeometry(bar);                  % in metres
check('the FEA geometry has the six CAD faces', g.NumFaces == 6);
model = createpde('structural', 'static-solid');
model.Geometry = g;
structuralProperties(model, 'YoungsModulus', 200e9, 'PoissonsRatio', 0.3);
structuralBC(model, 'Face', x0, 'Constraint', 'fixed');
structuralBoundaryLoad(model, 'Face', x1, 'SurfaceTraction', [1e6; 0; 0]);   % 1 MPa pull
generateMesh(model, 'Hmax', 0.01);
R = solve(model);
stretch = max(R.Displacement.ux);
check('stretch = sigma L / E = 1 um (within 10 %)', abs(stretch - 1e-6) < 1e-7);
mid = interpolateStress(R, 0.1, 0.01, 0.01);
check('stress mid-way = 1 MPa (within 3 %)', abs(mid.sxx - 1e6) < 3e4);

%% A file with two bodies
a = cadbox(10, 10, 10);
b = cadmove(cadbox(10, 10, 20), [30 0 0]);
f = fullfile(tempdir, 'q30_pair.step');
cadwrite(cadunion(a, b), f);
p = cadread(f);
parts = cadsolids(p);
check('cadsolids finds the two bodies', numel(parts) == 2);
v = sort([parts{1}.Volume, parts{2}.Volume]);
check('their volumes are 1000 and 2000 mm^3', all(abs(v - [1000 2000]) < 1e-3));
check('a single body stays one part', numel(cadsolids(a)) == 1);
delete(f);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
