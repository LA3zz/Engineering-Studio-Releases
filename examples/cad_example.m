%% 3-D modelling (CAD) with OpenCascade and the shared materials library
% Lengths in mm; mass properties in SI. See Help > 3-D modelling (CAD).
clear

%% 1. A mounting bracket: plate, two holes, rounded corners, a slot
plate = cadbox(120, 60, 10, 'Name', 'Bracket', 'Material', 'al6061');
holes = cadunion(cadcylinder(6, 10, 'Origin', [20 30 0]), ...
                 cadcylinder(6, 10, 'Origin', [100 30 0]));
slot = cadextrude(cadprofile({[50 20], 'line', [70 20], 'arc', [80 30], [70 40], ...
                              'line', [50 40], 'arc', [40 30], [50 20]}), 10);
bracket = cadcut(plate, holes, slot);
E = cadedges(bracket);
vertical = find(strcmp(E.kind, 'line') & abs(E.length - 10) < 1e-6 & ...
                (abs(E.midpoint(:,1)) < 1e-6 | abs(E.midpoint(:,1) - 120) < 1e-6));
bracket = cadfillet(bracket, 8, vertical');                 % round the four corners
fprintf('Bracket: %.0f mm^3, %.1f g of %s\n', bracket.Volume, 1000*bracket.Mass, bracket.Material);

%% 2. A revolved bush and its mass properties
bush = cadrevolve(cadrect(8, 25, 'Centre', [14 12.5], 'Plane', 'XZ'), 360, ...
                  'Axis', [0 0 1], 'Name', 'Bush', 'Material', 'bronze');
bush = cadchamfer(bush, 1);
M = cadmass(bush);
fprintf('Bush: mass %.1f g, Izz %.3g kg m^2\n', 1000*M.mass, M.inertia(3,3));

%% 3. Show them together and save STEP files
cadshow(bracket, cadmove(bush, [60 30 10]), 'Title', 'Bracket and bush')
folder = tempdir;
cadwrite(bracket, fullfile(folder, 'bracket.step'));
again = cadread(fullfile(folder, 'bracket.step'), 'Material', 'al6061');
fprintf('Read back: %.0f mm^3\n', again.Volume);

%% 4. The same bracket in other materials
L = matlibrary();
for key = {'al6061', 'steel', 'titanium', 'pla'}
    bracket.Material = key{1};
    fprintf('%-10s %7.1f g\n', key{1}, 1000 * bracket.Mass);
end
