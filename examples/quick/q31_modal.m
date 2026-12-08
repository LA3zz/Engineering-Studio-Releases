%% QUICK TEST 31: natural frequencies (FEA modal analysis)
% Run with F5. Every line prints PASS or FAIL.
% A steel bar 1 m long, 50 x 50 mm, checked against beam theory.
clear   % start fresh: an old variable named like a function would hide it

E = 200e9; rho = 7850; b = 0.05; L = 1;
I = b^4/12; A = b^2;
beam = @(bl) bl^2/(2*pi*L^2) * sqrt(E*I/(rho*A));   % Hz

%% Cantilever: one end fixed
model = createpde('structural', 'modal-solid');
model.Geometry = multicuboid(L, b, b);
structuralProperties(model, 'YoungsModulus', E, 'PoissonsRatio', 0.3, 'MassDensity', rho);
structuralBC(model, 'Face', 6, 'Constraint', 'fixed');   % the face at x = -L/2
generateMesh(model, 'Hmax', 0.025);
R = solve(model, 'FrequencyRange', [-Inf, 2*pi*400]);
f = R.NaturalFrequencies / (2*pi);
check('first bending mode = 1.875^2 beam value (within 2 %)', abs(f(1) - beam(1.875104))/beam(1.875104) < 0.02);
check('square bar: the two first bending modes are equal', abs(f(2) - f(1))/f(1) < 0.01);
check('second bending mode = 4.694^2 beam value (within 3 %)', abs(f(3) - beam(4.694091))/beam(4.694091) < 0.03);
check('every mode found is under 400 Hz', all(f <= 400));
check('mode shapes: one column per mode, largest movement 1', size(R.ModeShapes.ux, 2) == numel(f) && abs(max(R.ModeShapes.Magnitude(:,1)) - 1) < 1e-9);

%% Free-free: no supports
free = createpde('structural', 'modal-solid');
free.Geometry = multicuboid(L, b, b);
structuralProperties(free, 'YoungsModulus', E, 'PoissonsRatio', 0.3, 'MassDensity', rho);
generateMesh(free, 'Hmax', 0.05);
F = solve(free, 'ModeCount', 8);
ff = F.NaturalFrequencies / (2*pi);
check('six rigid-body modes at 0 Hz', all(ff(1:6) < 1e-3 * ff(7)));
check('first free-free bending = 4.730^2 beam value (within 3 %)', abs(ff(7) - beam(4.730041))/beam(4.730041) < 0.03);

%% Draw mode 1 of the cantilever
pdeplot3D(model, 'ColorMapData', R.ModeShapes.Magnitude, 'Deformation', R.ModeShapes, 'Mode', 1)
check('mode shape plotted', true);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
