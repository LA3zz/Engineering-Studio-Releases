%% QUICK TEST 13: moving graphics (hgtransform) and handle properties
% Run with F5. A Fibonacci spiral spins for a few seconds, then every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

n = 500;
R = linspace(0, 1, n);
T = 4/(1 + sqrt(5)) * pi * (1:n);
figure; newplot
spin = hgtransform;
scatter(spin, R.*cos(T), R.*sin(T), R*30 + 10, R, 'filled')   % a size and colour per point
daspect([1 1 1])
axis off
angle = 0;
for k = 1:300
    angle = angle + T(2);
    spin.Matrix = makehgtform('zrotate', -angle);
    pause(1/120)
end
M = spin.Matrix;
check('hgtransform Matrix', abs(M(1, 1) - cos(angle)) < 1e-9);

%% Properties with a dot
figure; h = plot(1:3, 1:3);
h.XData = 1:5; h.YData = (1:5).^2; h.LineWidth = 3;
check('h.YData', isequal(h.YData, [1 4 9 16 25]));
ax = gca; ax.XLim = [0 6];
check('ax.XLim', isequal(xlim, [0 6]));
delete(h);
check('delete(h) and isgraphics', ~isgraphics(h));

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
