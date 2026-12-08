%% QUICK TEST 29: CAD Studio models, holes and patterns
% Run with F5. Every line prints PASS or FAIL.
% The model examples/models/cad/bracket.escad opens in APPS > Design > CAD Studio.
clear   % start fresh: an old variable named like a function would hide it

%% Holes
b = cadbox(100, 60, 20, 'Material', 'steel');
h = cadhole(b, [50 30 20], 10);
check('a through hole removes pi r^2 t', abs(h.Volume - (120000 - pi*25*20)) < 1e-6);
h2 = cadhole(b, [50 30 20], 10, 'Depth', 5);
check('a blind hole 5 mm deep', abs(h2.Volume - (120000 - pi*25*5)) < 1e-6);
s = cadhole(b, [0 30 10], 6, 'Direction', [1 0 0]);
check('a hole along x', abs(s.Volume - (120000 - pi*9*100)) < 1e-6);

%% Patterns
c = cadbox(10, 10, 10);
row = cadpattern(c, 4, [20 0 0]);
check('four cubes in a row', abs(row.Volume - 4000) < 1e-6);
check('the row is 70 mm long', abs(row.BoundingBox(2,1) - 70) < 1e-3);
ring = cadpattern(cadmove(c, [40 0 0]), 6, 'Angle', 360);
check('six cubes round the z axis', abs(ring.Volume - 6000) < 1e-6);

%% A CAD Studio model
f = '';
for cand = {fullfile('..', 'models', 'cad', 'bracket.escad'), fullfile('models', 'cad', 'bracket.escad'), fullfile('examples', 'models', 'cad', 'bracket.escad')}
    if isfile(cand{1}) && isempty(f)
        f = cand{1};
    end
end
if isempty(f)
    fprintf('SKIP  bracket.escad: run this from the examples folder%s', '\n');
else
    [parts, names] = cadopen(f);
    check('the bracket model has two parts', numel(parts) == 2 && strcmp(names{1}, 'Bracket'));
    br = parts{1};
    check('bracket volume: plates, rib, two holes', abs(br.Volume - (52800 - 2*pi*16*8 + 512*8)) < 1e-3);
    check('bracket is aluminium 6061', strcmp(br.Material, 'aluminium'));
    M = cadmass(br);
    check('bracket mass from 2700 kg/m^3', abs(M.mass - 2700*br.Volume*1e-9) < 1e-12);
end

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
