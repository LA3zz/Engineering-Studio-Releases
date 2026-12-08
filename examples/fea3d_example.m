% 3-D finite elements with MATLAB PDE Toolbox commands: stress in a cantilever and heat in a fin.
% Press F5. Four figures open: the geometry with face numbers, the mesh, the von Mises stress on
% the deformed beam, and the temperature of the fin.
clear   % start fresh: an old variable named like a function would hide it

%% 1. Steel cantilever, 1 m x 0.1 m x 0.1 m, 1 kN downward load on the free end
model = createpde('structural', 'static-solid');
model.Geometry = multicuboid(1, 0.1, 0.1);         % x from -0.5 to 0.5, z from 0 to 0.1
figure; pdegplot(model, 'FaceLabels', 'on', 'FaceAlpha', 0.5); title('Faces')

structuralProperties(model, 'YoungsModulus', 200e9, 'PoissonsRatio', 0.3);
structuralBC(model, 'Face', 6, 'Constraint', 'fixed');                  % wall at x = -0.5
structuralBoundaryLoad(model, 'Face', 4, 'SurfaceTraction', [0; 0; -1e5]);  % 1 kN over 0.01 m^2

generateMesh(model, 'Hmax', 0.05);
figure; pdemesh(model); title('Mesh')
R = solve(model);

tip = interpolateDisplacement(R, 0.5, 0, 0.05);
I = 0.1 * 0.1^3 / 12;
fprintf('Tip deflection: FEA %.4e m, beam theory %.4e m\n', tip.uz, -1000 / (3 * 200e9 * I));
F = evaluateReaction(R, 'Face', 6);
fprintf('Reaction at the wall: Fz = %.1f N\n', F.Fz);
fprintf('Largest von Mises stress: %.2f MPa\n', max(R.VonMisesStress) / 1e6);

figure
pdeplot3D(model, 'ColorMapData', R.VonMisesStress, 'Deformation', R.Displacement)
title('von Mises stress (Pa), deformation exaggerated')

%% 2. Aluminium pin fin: base at 100 C, convection to 20 C air
fin = createpde('thermal', 'steadystate');
fin.Geometry = multicylinder(0.01, 0.1);           % 20 mm diameter, 100 mm long
thermalProperties(fin, 'ThermalConductivity', 200);
thermalBC(fin, 'Face', 1, 'Temperature', 100);     % base
thermalBC(fin, 'Face', [2 3], 'ConvectionCoefficient', 50, 'AmbientTemperature', 20);
generateMesh(fin, 'Hmax', 0.01);
T = solve(fin);
m = sqrt(4 * 50 / (200 * 0.02));                   % fin parameter
theory = 20 + 80 / (cosh(m * 0.1) + 50 / (m * 200) * sinh(m * 0.1));
fprintf('Fin tip temperature: FEA %.2f C, fin theory %.2f C\n', ...
        interpolateTemperature(T, 0, 0, 0.1), theory);
figure; pdeplot3D(fin, 'ColorMapData', T.Temperature); title('Fin temperature (C)')

%% 3. The same fin heating up from 20 C (transient)
fin.AnalysisType = 'transient';
thermalProperties(fin, 'ThermalConductivity', 200, 'MassDensity', 2700, 'SpecificHeat', 900);
thermalIC(fin, 20);
tlist = 0:30:300;
Tt = solve(fin, tlist);
tipT = interpolateTemperature(Tt, 0, 0, 0.1, 1:numel(tlist));
figure; plot(tlist, tipT, '-o'); grid on
xlabel('Time (s)'); ylabel('Tip temperature (C)'); title('Fin tip warming up')
