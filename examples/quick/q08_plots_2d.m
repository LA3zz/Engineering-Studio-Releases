%% QUICK TEST 8: the 2-D plot types
% Run with F5. Look at each figure: it should match its title.
clear   % start fresh: an old variable named like a function would hide it

x = linspace(0, 2*pi, 60);

figure('Name', 'Lines and markers');
subplot(2, 2, 1); plot(x, sin(x), 'b-', x, cos(x), 'r--'); legend('sin', 'cos'); grid on; title('plot');
subplot(2, 2, 2); scatter(randn(1, 80), randn(1, 80)); title('scatter');
subplot(2, 2, 3); stem(0:10, exp(-(0:10)/3)); title('stem');
subplot(2, 2, 4); stairs(0:10, floor((0:10)/2)); title('stairs');

figure('Name', 'Bars and areas');
subplot(2, 2, 1); bar([3 5 2; 4 1 6]); title('bar (grouped)');
subplot(2, 2, 2); bar([3 5 2; 4 1 6], 'stacked'); title('bar (stacked)');
subplot(2, 2, 3); barh([2 7 4]); title('barh');
subplot(2, 2, 4); area(1:5, [1 2 3 2 1; 1 1 2 1 1]'); title('area (stacked)');

figure('Name', 'Statistics and special axes');
subplot(2, 2, 1); histogram(randn(1, 500), 20); title('histogram');
subplot(2, 2, 2); errorbar(1:5, [2 3 3.5 4 4.2], 0.3 * ones(1, 5)); title('errorbar');
subplot(2, 2, 3); semilogy(1:10, 10.^(1:10)); title('semilogy');
subplot(2, 2, 4); pie([30 20 50]); title('pie');

figure('Name', 'Fields, images and shapes');
subplot(2, 2, 1); [X, Y] = meshgrid(-2:0.5:2); quiver(X, Y, -Y, X); axis equal; title('quiver');
subplot(2, 2, 2); imagesc(magic(8)); colorbar; title('imagesc');
subplot(2, 2, 3); contourf(peaks(30), 10); colorbar; title('contourf');
subplot(2, 2, 4); fill([0 1 0.5], [0 0 1], 'g'); hold on; rectangle('Position', [0.6 0.6 0.3 0.3], 'Curvature', [1 1]); axis equal; title('fill and rectangle');

figure('Name', 'Labels with TeX, limits, text');
t = linspace(0, 1, 100);
plot(t, 9.81 * t.^2 / 2, 'LineWidth', 2); grid on;
xlabel('t (s)'); ylabel('s (m)'); title('Free fall: s = g t^2 / 2, \theta_1 = 30\circ');
xlim([0 1]); ylim([0 5]); text(0.2, 3, 'text at (0.2, 3)');
yline(4.905, 'r--'); xline(1, 'k:');

disp('PASS  all 2-D plot commands ran (check the five figures by eye)')
