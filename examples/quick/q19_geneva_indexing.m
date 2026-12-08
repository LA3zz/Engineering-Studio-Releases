%% QUICK TEST 19: Geneva wheels and cam indexers
% Run with F5. Figures open; every line prints PASS or FAIL.
% The same designs are in APPS > Cam Designer (arrow) > Indexing.
clear   % start fresh: an old variable named like a function would hide it

%% External Geneva wheels: textbook peaks
G4 = geneva(4, 0.05);  G6 = geneva(6, 0.05);  G8 = geneva(8, 0.05);
check('4 slots: peak acceleration 5.41 x driver speed^2', abs(G4.max_accel - 5.4069) < 0.01);
check('6 slots: peak acceleration 1.35', abs(G6.max_accel - 1.3496) < 0.005);
check('8 slots: peak acceleration 0.70', abs(G8.max_accel - 0.6998) < 0.005);
check('centre distance a / sin(pi / n)', abs(G6.C - 0.05 / sin(pi / 6)) < 1e-12);
check('index 180 - 360/n degrees', abs(G6.index_angle - 120) < 1e-9);
check('acceleration jumps to tan(pi/n) at entry', abs(G6.entry_accel - tan(pi / 6)) < 1e-9);
check('one index turns the wheel 360/n', abs(G6.angle(end) - pi / 3) < 1e-12);

%% Internal Geneva: longer, gentler index, same direction
H = geneva(6, 0.05, 'Internal', true);
check('internal: index 240 degrees, same direction', abs(H.index_angle - 240) < 1e-9 && H.direction == 1);
check('internal: gentler than external', H.max_accel < G6.max_accel);

%% A cam indexer over the same index angle as the 4-slot Geneva
I = indexcam(4, G4.index_angle, 'Law', 'modsine');
check('modsine indexer: a third less peak acceleration', I.max_accel < 0.7 * G4.max_accel);
check('modsine indexer: no shock at the start', abs(I.accel(1)) < 1e-12);
figure
plot(G4.theta, G4.accel, I.theta, I.accel); grid on; xlim([0 120])
legend('4-slot Geneva', 'modsine cam indexer'); xlabel('Driver angle (deg)')
ylabel('Acceleration / driver speed^2'); title('Geneva against a cam indexer')

%% Torque on the driver with an inertia on the wheel
T = geneva(6, 0.05, 'Speed', '60 rpm', 'Inertia', 0.1);
check('driver torque = J alpha ratio', max(abs(T.torque - 0.1 * T.alpha .* T.ratio)) < 1e-9);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
