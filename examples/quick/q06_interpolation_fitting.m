%% QUICK TEST 6: interpolation and curve fitting
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Interpolation
x = 0:4;  y = x.^2;
check('interp1 linear', interp1(x, y, 2.5) == 6.5);
check('interp1 spline is exact for a parabola', abs(interp1(x, y, 2.5, 'spline') - 6.25) < 1e-12);
check('spline', abs(spline(x, y, 1.5) - 2.25) < 1e-12);
check('pchip keeps the data', pchip(x, y, 3) == 9);
[X, Y] = meshgrid(0:2, 0:2);
Z = X + 10 * Y;
check('interp2', abs(interp2(X, Y, Z, 1.5, 0.5) - 6.5) < 1e-12);

%% Polynomial fit
xd = [0 1 2 3 4 5];
yd = [1.1 2.9 5.2 7.1 8.8 11.2];
p = polyfit(xd, yd, 1);
check('polyfit slope close to 2', abs(p(1) - 2) < 0.1);
check('polyval', abs(polyval([1 0 -1], 3) - 8) < 1e-12);
check('polyder and polyint', isequal(polyder([1 2 3]), [2 2]) && isequal(polyint([2 2]), [1 2 0]));

%% Nonlinear fit: y = a exp(b t)
t = linspace(0, 2, 20);
yt = 3 * exp(-1.5 * t);
model = @(q, t) q(1) * exp(q(2) * t);
q = lsqcurvefit(model, [1 -1], t, yt);
check('lsqcurvefit recovers a = 3, b = -1.5', norm(q - [3 -1.5]) < 1e-5);

figure;
plot(xd, yd, 'o', xd, polyval(p, xd), '-');
legend('data', sprintf('fit: y = %.2f x + %.2f', p(1), p(2)));
grid on; title('polyfit');

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
