%% QUICK TEST 35: importing part files for FEA (STL, OBJ, STEP, IGES)
% Run with F5. Every line prints PASS or FAIL.
% Drag a part file onto the window (or right-click it in Current Folder > Import for
% FEA) and the import script is written for you.
clear   % start fresh: an old variable named like a function would hide it

%% An OBJ block drawn in millimetres (200 x 100 x 50), read in metres
f = fullfile(tempdir, 'q35_block.obj');
fid = fopen(f, 'w');
fprintf(fid, 'v %g %g %g\n', [0 0 0; 200 0 0; 200 100 0; 0 100 0; ...
                              0 0 50; 200 0 50; 200 100 50; 0 100 50]');
fprintf(fid, 'f %d %d %d %d\n', [1 4 3 2; 5 6 7 8; 1 2 6 5; 2 3 7 6; 3 4 8 7; 4 1 5 8]');
fclose(fid);
model = createpde('structural', 'static-solid');
gm = importGeometry(model, f, 'Units', 'mm');
check('the OBJ block has 6 faces', gm.NumFaces == 6);
generateMesh(model, 'Hmax', 0.05);
X = model.Mesh.Nodes;
check('mm became metres: 0.2 m long', abs(max(X(1,:)) - min(X(1,:)) - 0.2) < 1e-9);

%% A STEP part from CAD (a plate with a hole): CAD face numbers, metres
p = cadcut(cadbox(100, 60, 10), cadcylinder(10, 10, 'Origin', [50 30 0]));
s = fullfile(tempdir, 'q35_plate.step');
cadwrite(p, s);
m2 = createpde('structural', 'static-solid');
g2 = importGeometry(m2, s);
check('STEP faces match the CAD part', g2.NumFaces == p.NumFaces);
generateMesh(m2, 'Hmax', 0.01);
X2 = m2.Mesh.Nodes;
check('the STEP plate is 0.1 m long', abs(max(X2(1,:)) - min(X2(1,:)) - 0.1) < 1e-6);

%% The same part as IGES
i = fullfile(tempdir, 'q35_plate.igs');
cadwrite(p, i);
g3 = importGeometry(i);
check('IGES reads the same faces', g3.NumFaces == p.NumFaces);
delete(f); delete(s); delete(i);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
