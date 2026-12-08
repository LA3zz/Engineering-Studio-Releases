%% 3-D FEA WITH MORE THAN 1.5 MILLION NODES
% A solid steel cantilever, 1 m x 0.4 m x 0.3 m, with 6 kN on its free end. It is solved on a
% small, a medium and a very large mesh, to show what refining changes and what it costs.
%
% The last mesh has 1,525,293 nodes (4.6 million unknowns). Close other large programs first:
% it needs about 7 GB of memory and about 3 minutes. The Stop button works while it runs.
% For a quicker run, delete the last value of "sizes".

clear; close all
sizes = [0.05 0.02 0.00875];         % element size (m): 9 thousand, 128 thousand, 1.5 million nodes

E = 200e9; nu = 0.3;                 % steel
L = 1; b = 0.4; h = 0.3;
P = 6000;                            % N
I = b * h^3 / 12;
G = E / (2 * (1 + nu));
% bending plus shear: a beam this thick also shears noticeably
exact = -(P * L^3 / (3 * E * I) + P * L / (5/6 * G * b * h));

% 'vs beam' is the difference from beam theory, which is itself approximate for a thick beam
fprintf('%-9s %10s %10s %10s %10s %12s %8s\n', 'Hmax', 'nodes', 'unknowns', 'mesh (s)', ...
        'solve (s)', 'tip (mm)', 'vs beam');
for hmax = sizes
    model = createpde('structural', 'static-solid');
    model.Geometry = multicuboid(L, b, h);
    structuralProperties(model, 'YoungsModulus', E, 'PoissonsRatio', nu);
    structuralBC(model, 'Face', 6, 'Constraint', 'fixed');                     % wall
    structuralBoundaryLoad(model, 'Face', 4, 'SurfaceTraction', [0; 0; -P / (b * h)]);
    tic
    generateMesh(model, 'Hmax', hmax);
    tMesh = toc;
    n = size(model.Mesh.Nodes, 2);
    tic
    R = solve(model);
    tSolve = toc;
    tip = interpolateDisplacement(R, L / 2, 0, h / 2);
    fprintf('%-9.5f %10d %10d %10.1f %10.1f %12.6f %7.2f%%\n', hmax, n, 3 * n, tMesh, ...
            tSolve, 1000 * tip.uz, 100 * abs(tip.uz - exact) / abs(exact));
end
fprintf('Beam theory with shear: %.6f mm\n', 1000 * exact);

%% Check: the wall must carry the whole load
F = evaluateReaction(R, 'Face', 6);
fprintf('Force at the wall: %.3f N (load %.0f N)\n', F.Fz, P);

%% Results on the finest mesh (drag = rotate, wheel = zoom)
figure
pdeplot3D(model, 'ColorMapData', R.VonMisesStress, 'Deformation', R.Displacement)
title(sprintf('von Mises stress (Pa), %d nodes', n))

figure
pdeplot3D(model, 'ColorMapData', R.Displacement.Magnitude)
title('Displacement (m)')
