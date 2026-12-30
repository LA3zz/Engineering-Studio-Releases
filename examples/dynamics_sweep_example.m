%% Dynamics: many runs of one model (a sweep, then the best value)
% A pendulum with a damper in its pin: how much damping settles it fastest? The model is
% built inside the loop, so any of its numbers can be swept. Run with F5.
clear

%% 1. Sweep the damping
c = [0.2 0.5 1 2 3 4 6 9 14];                 % N m s/rad
settle = zeros(size(c));
figure; hold on
for k = 1:numel(c)
    [t, q] = swing(c(k));
    settle(k) = settling(t, q);
    plot(t, rad2deg(q))
end
hold off; grid on
xlabel('t (s)'); ylabel('angle (degrees)'); title('The same pendulum, nine dampers')

%% 2. The best of them, found more closely
[~, i] = min(settle);
best = fminbnd(@(x) settled(x), c(max(i-1, 1)), c(min(i+1, numel(c))));
fprintf('Fastest settling: %.2f s with a damper of %.2f N m s/rad\n', settled(best), best);
% Hand value: no overshoot at all needs c = 2*sqrt(I*m*g*L); settling to 5 % is fastest
% with about 0.69 of that, which lets it overshoot by just 5 %.
I = 1*1^2 + 2/5*1*0.05^2;
fprintf('Critical damping (hand value): %.2f N m s/rad\n', 2*sqrt(I*1*9.80665*1));

figure
plot(c, settle, 'o-'); grid on
xlabel('damping (N m s/rad)'); ylabel('time to stay within 5 % (s)')
title('Too little damping swings, too much creeps')

function ts = settled(c)
    [t, q] = swing(c);
    ts = settling(t, q);
end

function [t, q] = swing(c)
    M = dynmodel('Name', 'pendulum');
    M = dynbody(M, 'bob', 'sphere', 'Size', 0.1, 'Mass', 1, 'Pos', [0 0 -1]);
    M = dynjoint(M, 'pin', 'hinge', 'world', 'bob', 'Anchor', [0 0 0], 'Axis', [0 1 0], ...
                 'Initial', 0.2, 'Damping', c);
    R = dynsim(M, 'Time', 10, 'Frames', 1001);
    t = R.t;
    q = R.joints.pin.q;
end

function ts = settling(t, q)
    out = find(abs(q) > 0.05*abs(q(1)));
    ts = t(out(end));
end
