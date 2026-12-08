%% QUICK TEST 4: integrals, roots and optimisation
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Integrals
check('integral of x^2 from 0 to 3 is 9', abs(integral(@(x) x.^2, 0, 3) - 9) < 1e-10);
check('integral to infinity', abs(integral(@(x) exp(-x), 0, Inf) - 1) < 1e-8);
check('integral2 over a unit square', abs(integral2(@(x, y) x.*y, 0, 1, 0, 1) - 0.25) < 1e-8);
x = linspace(0, pi, 201);
check('trapz of sin from 0 to pi', abs(trapz(x, sin(x)) - 2) < 1e-4);
check('cumtrapz ends at trapz', abs(cumtrapz(x, sin(x))(end) - trapz(x, sin(x))) < 1e-12);
check('diff and gradient', isequal(diff([1 4 9 16]), [3 5 7]) && all(gradient([1 2 3]) == 1));

%% Roots
r = fzero(@(x) x.^3 - 2*x - 5, 2);
check('fzero (Wallis'' cubic)', abs(r - 2.0945514815) < 1e-8);
p = roots([1 -6 11 -6]);
check('roots of a polynomial', norm(sort(p) - [1; 2; 3]) < 1e-10);
F = @(v) [v(1)^2 + v(2)^2 - 4; v(1) - v(2)];
v = fsolve(F, [1; 1]);
check('fsolve: circle meets the line y = x', norm(v - sqrt(2) * [1; 1]) < 1e-6);

%% Optimisation
xm = fminsearch(@(x) (x(1) - 1)^2 + (x(2) + 2)^2, [0 0]);
check('fminsearch finds (1, -2)', norm(xm - [1 -2]) < 1e-3);
xb = fminbnd(@(x) (x - 2)^2, 0, 5);
check('fminbnd', abs(xb - 2) < 1e-5);
% smallest x1 + x2 with x1 + 2 x2 >= 2 and x >= 0
xl = linprog([1; 1], [-1 -2], -2, [], [], [0; 0], []);
check('linprog', abs(sum(xl) - 1) < 1e-6);
% fmincon: closest point to (2, 2) inside the unit disc
xc = fmincon(@(x) sum((x - [2 2]).^2), [0 0], [], [], [], [], [], [], @(x) deal(sum(x.^2) - 1, []));
check('fmincon with a nonlinear constraint', norm(xc - [1 1] / sqrt(2)) < 1e-4);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
