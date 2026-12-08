%% Lab 2: Spring Constant from a Static Load Test
% *Course:* Mechanics Lab  |  *Group:* 4
%
% This report finds the stiffness $k$ of a coil spring from measured loads and extensions
% with _Hooke's law_ and a least-squares straight-line fit. To turn this script into a report,
% run one of these lines (or use File > Publish):
%
%  publish('publish_lab_report.m')          % HTML
%  publish('publish_lab_report.m', 'pdf')   % PDF
%  publish('publish_lab_report.m', 'doc')   % Word
%
% * Apparatus: spring, hanger, slotted masses, steel rule
% * Method: add masses one at a time and record the extension
%
% $$F = k\,x \qquad k = \frac{\sum x_i F_i}{\sum x_i^2}$$
clear   % start fresh: an old variable named like a function would hide it

%% Measured data
% Extensions |x| are in metres and loads |F| in newtons (masses times 9.81).
x = [0.010 0.021 0.029 0.041 0.050 0.061];
F = [0.98 2.05 2.96 4.04 5.01 5.97];
table_of_data = [x' F']

%% Least-squares fit
% A first-order polynomial gives the slope (the spring constant) and the intercept.
p = polyfit(x, F, 1);
k = p(1);
fprintf('Spring constant k = %.1f N/m\n', k);
fprintf('Intercept        = %.3f N\n', p(2));
fprintf('RMS residual     = %.4f N\n', rms_residual(F, polyval(p, x)));

%% Force against extension
figure
plot(x, F, 'o', x, polyval(p, x), '-')
grid on
xlabel('Extension x (m)'); ylabel('Force F (N)')
legend('measured', 'least-squares fit', 'Location', 'northwest')
title('Force against extension')

%% Conclusion
% The measured spring constant is about 99 N/m. The small intercept shows the spring was
% close to unloaded at the zero reading.

function r = rms_residual(a, b)
r = sqrt(mean((a - b).^2));
end
