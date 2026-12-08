%% QUICK TEST 7: symbolic mathematics
% Run with F5. Every line prints PASS or FAIL. Results also print as formulas.
clear   % start fresh: an old variable named like a function would hide it

syms x t s

%% Calculus
d = diff(sin(x)^2, x)
check('diff', abs(double(subs(d - sin(2*x), x, 0.7))) < 1e-12);
i1 = int(x^2, x, 0, 3)
check('definite int', double(i1) == 9);
i2 = int(exp(-x), x)
check('indefinite int', abs(double(subs(diff(i2, x) - exp(-x), x, 0.7))) < 1e-12);
L = limit(sin(x)/x, x, 0)
check('limit', double(L) == 1);
T = taylor(exp(x), x, 'Order', 4)
check('taylor', double(subs(T, x, 1)) == 1 + 1 + 1/2 + 1/6);

%% Algebra
sol = solve(x^2 - 5*x + 6 == 0, x)
check('solve a quadratic', isequal(sort(double(sol(:)))', [2 3]));
e = simplify((x^2 - 1)/(x - 1))
check('simplify', double(subs(e, x, 4)) == 5);
check('subs', double(subs(x^3, x, 2)) == 8);
e2 = expand((x + 1)^2)
check('expand', double(subs(e2, x, 3)) == 16);

%% Laplace transforms
F = laplace(exp(-2*t), t, s)
check('laplace', double(subs(F, s, 1)) == 1/3);
f = ilaplace(1/(s*(s + 1)), s, t)
check('ilaplace', abs(double(subs(f, t, 1)) - (1 - exp(-1))) < 1e-12);

%% To a numeric function
g = matlabFunction(x^2 + 1);
check('matlabFunction', g(3) == 10);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
