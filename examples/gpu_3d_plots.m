%% GPU 3-D PLOTS: TRY TURNING THEM
% Every figure below is drawn by the graphics card. Drag to rotate, mouse wheel or
% right-drag to zoom, middle-drag to pan. The grid stays on the back faces as you turn.
% Figure window View > GPU 3-D View switches to the old drawing to compare.

clear; close all
[X, Y] = meshgrid(linspace(-3, 3, 61));
Z = 3*(1-X).^2.*exp(-X.^2-(Y+1).^2) - 10*(X/5-X.^3-Y.^5).*exp(-X.^2-Y.^2) ...
    - exp(-(X+1).^2-Y.^2)/3;

figure
surf(X, Y, Z)
title('surf'); xlabel('x'); ylabel('y'); zlabel('z'); colorbar

figure
mesh(X, Y, Z)
title('mesh (hidden lines)')

%% Lines and points
t = linspace(0, 10*pi, 800);
figure
plot3(sin(t), cos(t), t, 'LineWidth', 1.5, 'DisplayName', 'helix')
hold on
plot3(0.5*cos(t), 0.5*sin(t), t, '--', 'DisplayName', 'inner, dashed')
hold off
legend; grid on
title('plot3'); xlabel('sin t'); ylabel('cos t'); zlabel('t')

figure
scatter3(randn(300, 1), randn(300, 1), randn(300, 1), 'filled')
title('scatter3')

%% Contour lines in 3-D and subplots
figure
contour(X, Y, Z, 15)
view(3)
title('contour + view(3)')

figure
subplot(1, 2, 1)
surf(X, Y, Z); shading interp; colormap jet
title('shading interp')
subplot(1, 2, 2)
surf(X, Y, Z); view(2)
title('view(2): from the top')

%% Filled contours in 3-D, a custom colormap, and 2-D next to 3-D
figure
contourf(X, Y, Z, 12)
view(3)
title('contourf + view(3): flat at z = 0, as in MATLAB')

figure
surf(X, Y, Z)
colormap([0.13 0.40 0.67; 0.40 0.66 0.81; 0.97 0.97 0.97; 0.94 0.54 0.38; 0.70 0.09 0.17])
colorbar
title('custom colormap: one band per row')

figure
subplot(1, 2, 1)
plot(linspace(-3, 3, 61), Z(31, :), 'LineWidth', 1.5); grid on
title('2-D: the middle row of Z')
subplot(1, 2, 2)
surf(X, Y, Z)
title('3-D: turn me')
