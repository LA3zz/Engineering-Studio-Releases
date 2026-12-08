%% QUICK TEST 34: gears as CAD parts, and an assembly as a vibration model
% Run with F5. Every line prints PASS or FAIL.
% CAD Studio: Solids > Gear; the 3-D Gears app: Send to CAD Studio; Send to Vibrations.
clear   % start fresh: an old variable named like a function would hide it

%% A meshing spur pair (module 2, 20 and 40 teeth, centres 60 mm apart)
g1 = cadgear(20, 2, 20, 'Bore', 10, 'Name', 'Pinion');
g2 = cadgear(40, 2, 20, 'Origin', [60 0 0], 'Angle', 180 + 180/40, 'Name', 'Gear');
B1 = g1.BoundingBox;
check('the pinion tip diameter is (z + 2) m = 44 mm', abs(B1(2,1) - B1(1,1) - 44) < 0.2);
check('the teeth are exact curves: few faces', g1.NumFaces < 160);
common = 0;
try
    common = cadintersect(g1, g2).Volume;
catch
    common = 0;   % nothing in common
end
check('the pair meshes without clashing', common < 1e-3);
wrong = cadrotate(g2, 180/40, 'Point', [60 0 0]);   % half a tooth off
check('half a tooth off they clash', cadintersect(g1, wrong).Volume > 1);

%% A helical gear, a ring gear and a rack
h = cadgear(30, 2, 20, 'Kind', 'helical', 'Helix', 20);
ring = cadgear(60, 2, 15, 'Kind', 'internal', 'Rim', 4);
r = cadgear(12, 2, 20, 'Kind', 'rack');
Bh = h.BoundingBox; Br = ring.BoundingBox;
check('a helical gear is bigger: module / cos(helix)', Bh(2,1) - Bh(1,1) > 2*30/cosd(20));
check('the ring is 2 (z m / 2 + 1.25 m + rim) across', abs(Br(2,1) - Br(1,1) - 2*(60 + 2.5 + 8)) < 0.2);
check('the rack has mass', r.Mass > 0);

%% Two parts as a vibration model
base = cadbox(200, 200, 20, 'Name', 'Base');
block = cadbox(40, 40, 40, 'Origin', [80 80 20], 'Name', 'Block');
sys = cadvib({base, block});
md = vibmodes(sys, 6);
check('six rigid-body modes on the springs', numel(md.fn) == 6 && all(md.fn > 0));

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
