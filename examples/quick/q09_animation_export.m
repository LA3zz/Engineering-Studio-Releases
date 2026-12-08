%% QUICK TEST 9: animation and saving figures
% Run with F5. A dot travels along a sine wave, then the figure is saved in four formats.
clear   % start fresh: an old variable named like a function would hide it

figure;
h = animatedline('Color', 'b', 'LineWidth', 1.5);
axis([0 2*pi -1.2 1.2]); grid on; title('animatedline + drawnow');
for x = linspace(0, 2*pi, 80)
    addpoints(h, x, sin(x));
    drawnow limitrate
end

% moving marker: update the data of one plotted point
figure;
p = plot(0, 0, 'ro', 'MarkerSize', 10); axis([0 2*pi -1.2 1.2]); grid on;
title('set(h, ''XData'', ...) moves a marker');
for x = linspace(0, 2*pi, 40)
    set(p, 'XData', x, 'YData', cos(x));
    drawnow
end

%% Save the current figure
folder = fullfile(tempdir, 'es_quick_export');
if ~isfolder(folder), mkdir(folder); end
names = {'fig.png', 'fig.svg', 'fig.pdf'};
for k = 1:numel(names)
    saveas(gcf, fullfile(folder, names{k}));
    check(['saveas ' names{k}], isfile(fullfile(folder, names{k})));
end
exportgraphics(gcf, fullfile(folder, 'fig_export.png'));
check('exportgraphics', isfile(fullfile(folder, 'fig_export.png')));
fprintf('Files are in %s\n', folder);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
