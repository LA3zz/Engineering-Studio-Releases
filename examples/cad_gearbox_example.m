%% A complete gearbox: CAD model, stress, natural frequencies and vibration
% The model examples/models/cad/gearbox.escad is a single-stage 3:1 reducer built in
% CAD Studio, 7 parts and 133 history steps:
%   Housing   cast iron: filleted box shelled to 10 mm walls, a base plate with six
%             counterbored mounting holes, a flange with 12 tapped M8 holes, two pairs of
%             bearing bosses with counterbored bores, ribs, 12 cooling fins (pattern and
%             mirror), a tapped M16 drain and a rounded inspection window, chamfers
%   Cover     aluminium: rounded plate, stiffening ribs, an oil filler boss (tapped M24),
%             a breather with 8 vent holes, a lifting eye, 12 countersunk screw holes
%   Pinion    20 teeth, module 2 (exact involute), keyway
%   Wheel     60 teeth, 6 lightening holes, keyway
%   Shafts    revolved, stepped, keyways, circlip grooves, chamfered ends
%   Coupling  hub and flange with 6 bolt holes, fillet and chamfer
% The housing is Fixed; the cover, shafts, gears and coupling are placed with mates, and
% a gear mate links the pinion and wheel: in CAD Studio, Assembly > Turn spins the
% coupling and the gears follow (3:1).
% Open it in CAD Studio (APPS > Design > CAD Studio, or double-click it in Current
% Folder) to see the steps, the exploded view, and Send to FEA / Send to Vibrations.
clear

%% 1. Open the model: parts, masses and a bill of materials
file = fullfile('models', 'cad', 'gearbox.escad');   % next to this script
t0 = tic;
[parts, names] = cadopen(file);
fprintf('%d parts:\n', numel(parts));
for i = 1:numel(parts)
    fprintf('  %-12s %-10s %6.2f kg  %4d faces\n', names{i}, parts{i}.Material, ...
            parts{i}.Mass, parts{i}.NumFaces);
end
B = cadbom(parts);
fprintf('Total mass %.1f kg (opened and rebuilt in %.1f s)\n', sum(B.TotalMass), toc(t0));

%% 2. Gear loads: 100 N m on the output shaft
T_out = 100;                         % N m
ratio = 60 / 20;
r_wheel = 0.060;                     % pitch radius, m (60 teeth x 2 mm / 2)
Ft = T_out / r_wheel;                % tangential tooth force, N
Fr = Ft * tand(20);                  % radial (separating) force, N
fprintf('Input torque %.1f N m, tooth force %.0f N tangential, %.0f N radial\n', ...
        T_out / ratio, Ft, Fr);

%% 3. Stress in the housing: base bolted down, bearing loads in the output bores
H = parts{strcmp(names, 'Housing')};
F = cadfaces(H);
base = F.index(strcmp(F.kind, 'plane') & F.normal(:,3) < -0.99 & abs(F.centre(:,3)) < 1e-6);
bores = F.index(strcmp(F.kind, 'cylinder') & abs(F.radius - 31) < 0.01);  % 62 mm seats
area = sum(F.area(ismember(F.index, bores))) * 1e-6;                      % m^2
t0 = tic;
model = createpde('structural', 'static-solid');
model.Geometry = cadgeometry(H);
M = matprops(H.Material);
structuralProperties(model, 'YoungsModulus', M.E, 'PoissonsRatio', M.nu);
structuralBC(model, 'Face', base, 'Constraint', 'fixed');
% the wheel pushes its bearings down and away from the pinion (+x): spread over the seats
structuralBoundaryLoad(model, 'Face', bores, 'SurfaceTraction', [Fr; 0; -Ft] / area);
generateMesh(model, 'Hmax', 0.02);
fprintf('Mesh: %d nodes in %.1f s\n', size(model.Mesh.Nodes, 2), toc(t0));
t0 = tic;
R = solve(model);
fprintf('Static solve %.1f s\n', toc(t0));
fprintf('Housing: %d nodes, peak von Mises %.2f MPa, largest movement %.2f um\n', ...
        size(model.Mesh.Nodes, 2), max(R.VonMisesStress) / 1e6, ...
        1e6 * max(R.Displacement.Magnitude));
figure; pdeplot3D(model, 'ColorMapData', R.VonMisesStress, 'Deformation', R.Displacement)
title('Gearbox housing: von Mises stress (Pa)')

%% 4. Natural frequencies of the bolted-down housing
modal = createpde('structural', 'modal-solid');
modal.Geometry = model.Geometry;
structuralProperties(modal, 'YoungsModulus', M.E, 'PoissonsRatio', M.nu, ...
                     'MassDensity', M.rho);
structuralBC(modal, 'Face', base, 'Constraint', 'fixed');
generateMesh(modal, 'Hmax', 0.02);
t0 = tic;
Rm = solve(modal, 'ModeCount', 4);
fprintf('Modal solve %.1f s\n', toc(t0));
disp('Housing natural frequencies (Hz):'); disp(Rm.NaturalFrequencies' / (2*pi));
figure; pdeplot3D(modal, 'ColorMapData', Rm.ModeShapes.Magnitude, ...
                  'Deformation', Rm.ModeShapes, 'Mode', 1)
title('First mode of the housing')

%% 5. The whole gearbox as a vibration model (Send to Vibrations)
% Each part a rigid body; the mates become springs where the faces meet, touching
% parts are linked, and the fixed housing is tied to the ground.
t0 = tic;
sys = cadvib(file);
fprintf('Vibration model built in %.1f s\n', toc(t0));
md = vibmodes(sys, 6);
disp('Rigid-body modes of the assembly on its links (Hz):'); disp(md.fn(:)');
% vibapp(sys)   % open it in the Vibrations window to animate the modes
