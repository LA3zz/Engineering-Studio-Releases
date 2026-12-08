%% QUICK TEST 32: assemblies (mates and the bill of materials)
% Run with F5. Every line prints PASS or FAIL.
% In CAD Studio: Place tab > Mate and Exploded View; Evaluate tab > Bill of Materials.
clear   % start fresh: an old variable named like a function would hide it

%% A plate with a hole, a block and a pin
plate = cadhole(cadbox(100, 100, 10, 'Name', 'Plate'), [30 40 10], 10);
blk = cadmove(cadbox(20, 20, 20, 'Name', 'Block'), [300 0 50]);
pin = cadrotate(cadcylinder(5, 40, 'Name', 'Pin'), 90, 'Axis', [1 0 0]);
F = cadfaces(plate); top = F.index(F.normal(:,3) > 0.99);
hole = F.index(strcmp(F.kind, 'cylinder'));
G = cadfaces(blk); bot = G.index(G.normal(:,3) < -0.99);
H = cadfaces(pin); side = H.index(strcmp(H.kind, 'cylinder'));

%% Mates
on = cadmate(blk, bot, plate, top);
check('coincident: the block sits on the plate (z = 10)', abs(on.BoundingBox(1,3) - 10) < 1e-6);
gap = cadmate(blk, bot, plate, top, 'Type', 'distance', 'Offset', 5);
check('distance: a 5 mm gap', abs(gap.BoundingBox(1,3) - 15) < 1e-6);
inhole = cadmate(pin, side, plate, hole, 'Type', 'concentric');
c = mean(inhole.BoundingBox);
check('concentric: the pin is on the hole axis', abs(c(1) - 30) < 1e-6 && abs(c(2) - 40) < 1e-6);
check('a mate only moves the part', abs(inhole.Volume - pin.Volume) < 1e-6);

%% Bill of materials
pin2 = cadmove(inhole, [40 0 0]);
B = cadbom({plate, on, inhole, pin2});
check('three kinds of part', numel(B.Item) == 3);
check('two pins share a row', B.Qty(3) == 2);
check('total mass adds up', abs(sum(B.TotalMass) - (plate.Mass + on.Mass + 2*inhole.Mass)) < 1e-9);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
