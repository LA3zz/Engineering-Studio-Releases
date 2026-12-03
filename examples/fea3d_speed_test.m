%% 3-D FEA SPEED AND VIEW TEST
% Solves the same steel cantilever on three meshes (coarse -> fine), prints the solve time,
% the size of each model and the tip deflection against beam theory, then shows the finest
% result in 3-D. Press F5, then try the figures:
%   drag = rotate, mouse wheel or right-drag = zoom, middle-drag = pan.
% Figure window View > GPU 3-D View switches between the new GPU view and the old one,
% so you can feel the difference.

clear; close all
E = 200e9; nu = 0.3;                 % steel
L = 1; b = 0.1; h = 0.1;             % 1 m x 0.1 m x 0.1 m
P = 1000;                            % 1 kN on the free end
exact = -P * L^3 / (3 * E * (b * h^3 / 12));

fprintf('%-8s %8s %10s %10s %12s %8s\n', 'Hmax', 'nodes', 'unknowns', 'solve (s)', ...
        'tip (mm)', 'error');
for hmax = [0.05 0.03 0.02]
    model = createpde('structural', 'static-solid');
    model.Geometry = multicuboid(L, b, h);
    structuralProperties(model, 'YoungsModulus', E, 'PoissonsRatio', nu);
    structuralBC(model, 'Face', 6, 'Constraint', 'fixed');                     % wall
    structuralBoundaryLoad(model, 'Face', 4, 'SurfaceTraction', [0; 0; -P / (b * h)]);
    generateMesh(model, 'Hmax', hmax);
    n = size(model.Mesh.Nodes, 2);
    tic
    R = solve(model);
    t = toc;
    tip = interpolateDisplacement(R, L / 2, 0, h / 2);
    fprintf('%-8.3f %8d %10d %10.2f %12.4f %7.2f%%\n', hmax, n, 3 * n, t, 1000 * tip.uz, ...
            100 * abs(tip.uz - exact) / abs(exact));
end
fprintf('Beam theory tip deflection: %.4f mm\n', 1000 * exact);

%% Look at the finest result (rotate it!)
figure
pdeplot3D(model, 'ColorMapData', R.VonMisesStress, 'Deformation', R.Displacement)
title('von Mises stress (Pa) on the deformed beam')

figure
pdemesh(model); title(sprintf('Mesh: %d nodes', n))

%% Heat: a pin fin, steady state and warming up
fin = createpde('thermal', 'transient');
fin.Geometry = multicylinder(0.01, 0.1);
thermalProperties(fin, 'ThermalConductivity', 200, 'MassDensity', 2700, 'SpecificHeat', 900);
thermalBC(fin, 'Face', 1, 'Temperature', 100);
thermalBC(fin, 'Face', [2 3], 'ConvectionCoefficient', 50, 'AmbientTemperature', 20);
thermalIC(fin, 20);
generateMesh(fin, 'Hmax', 0.005);
tic
T = solve(fin, 0:20:300);
fprintf('Transient fin, %d nodes, 16 output times: %.2f s\n', size(fin.Mesh.Nodes, 2), toc);
figure
pdeplot3D(fin, 'ColorMapData', T.Temperature(:, end))
title('Fin temperature after 300 s (C)')
