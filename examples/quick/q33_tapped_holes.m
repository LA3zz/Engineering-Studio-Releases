%% QUICK TEST 33: tapped (threaded) holes
% Run with F5. Every line prints PASS or FAIL.
% In CAD Studio: Hole, Type = tapped, Thread = M8 (the thread is drawn as purple rings).
clear   % start fresh: an old variable named like a function would hide it

b = cadbox(40, 40, 20);
h = cadhole(b, [20 20 20], 'M8', 'Depth', 15);
check('an M8 tapped hole is drilled at 6.8 mm', abs((b.Volume - h.Volume) - pi*3.4^2*15) < 1e-6);
h2 = cadhole(b, [10 10 20], 'M12');
check('an M12 through hole is drilled at 10.2 mm', abs((b.Volume - h2.Volume) - pi*5.1^2*20) < 1e-6);
check('the note names the thread', any(contains(h.Notes, 'M8')));
ok = true;
try
    cadhole(b, [20 20 20], 'M7');
    ok = false;
catch
end
check('M7 is not a standard coarse size', ok);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
