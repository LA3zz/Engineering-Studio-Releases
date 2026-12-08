%% QUICK TEST 15: two y-axes, annotations, function plots, images, movies, BVP/DDE/PDE
% Run with F5. Figures open; every line prints PASS or FAIL.
% input, inputdlg, questdlg, ginput ... wait for you, so they are not run here; try
%   x = input('Number: ')   or   [px, py] = ginput(3)   in the Command Window.
clear   % start fresh: an old variable named like a function would hide it

%% Two y-axes and annotations
t = linspace(0, 10, 200);
figure
yyaxis left
plot(t, sin(t))
ylabel('Displacement (mm)')
yyaxis right
plot(t, 20*cos(t))
ylabel('Force (N)')
annotation('textarrow', [0.3 0.4], [0.8 0.65], 'String', 'peak')
annotation('textbox', [0.6 0.15 0.25 0.08], 'String', 'yyaxis + annotation')
check('yyaxis and annotation', true);

%% Plots of functions
figure
subplot(1, 2, 1); fimplicit(@(x, y) x.^2/4 + y.^2 - 1); axis equal; title('fimplicit')
subplot(1, 2, 2); fsurf(@(x, y) sin(x).*cos(y), [-pi pi]); title('fsurf')
check('fimplicit and fsurf', true);

%% True-colour images, getframe and movie
img = zeros(60, 80, 3, 'uint8');
img(:, :, 1) = repmat(uint8(linspace(0, 255, 80)), 60, 1);   % red ramp
img(20:40, 30:50, 3) = 255;                                   % blue square
file = fullfile(tempdir, 'q15_image.png');
imwrite(img, file);
back = imread(file);
check('imwrite / imread', isequal(back, img) && isa(back, 'uint8'));
check('rgb2gray', isequal(size(rgb2gray(back)), [60 80]));
check('im2double', max(im2double(back), [], 'all') == 1);
figure
imshow(back)
F = getframe(gcf);
check('getframe', isa(F.cdata, 'uint8') && size(F.cdata, 3) == 3);
for k = 1:5
    imshow(circshift(back, 10*k, 2));
    F(k) = getframe(gcf);
end
movie(F, 1, 10)
check('movie of 5 frames', numel(F) == 5);

%% Boundary-value problem: y'' = -y, y(0) = 0, y(pi/2) = 1  ->  y = sin(x)
init = bvpinit(linspace(0, pi/2, 10), [0 1]);
sol = bvp4c(@(x, y) [y(2); -y(1)], @(ya, yb) [ya(1); yb(1) - 1], init);
y = deval(sol, pi/6);
check('bvp4c', abs(y(1) - 0.5) < 1e-4);

%% Delay equation: y'(t) = -y(t - 1), y = 1 before t = 0  ->  y(1) = 0
sol = dde23(@(t, y, Z) -Z, 1, 1, [0 2]);
check('dde23', abs(deval(sol, 1)) < 1e-3);

%% Heat equation: u_t = u_xx on 0..1, u = 0 at both ends
x = linspace(0, 1, 21);
tt = linspace(0, 0.1, 5);
u = pdepe(0, @heat, @(x) sin(pi*x), @ends, x, tt);
check('pdepe', abs(u(end, 11) - exp(-pi^2*0.1)) < 5e-3);
figure
surf(x, tt, u)
xlabel('x'); ylabel('t'); title('pdepe: heat equation')

function [c, f, s] = heat(x, t, u, dudx)
    c = 1; f = dudx; s = 0;
end

function [pl, ql, pr, qr] = ends(xl, ul, xr, ur, t)
    pl = ul; ql = 0; pr = ur; qr = 0;
end

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
