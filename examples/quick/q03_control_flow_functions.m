%% QUICK TEST 3: control flow, functions and errors
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% if / for / while / switch
total = 0;
for k = 1:10
    if mod(k, 2) == 0
        continue
    end
    total = total + k;
end
check('for with continue (sum of odd numbers)', total == 25);

n = 0;
while true
    n = n + 1;
    if n >= 5, break; end
end
check('while with break', n == 5);

material = 'aluminium';
switch material
    case {'steel', 'iron'}
        E = 200;
    case 'aluminium'
        E = 69;
    otherwise
        E = 0;
end
check('switch with text and a cell case', E == 69);

%% Functions
f = @(x) x.^2 + 1;
check('anonymous function', f(3) == 10);
g = @(x, y) hypot(x, y);
check('two inputs', g(3, 4) == 5);
h = @sin;
check('handle to a built-in', abs(h(pi/2) - 1) < 1e-12);
[m, s] = stats([2 4 6]);
check('local function with two outputs', m == 4 && s == 2);
check('nargin inside a function', count_inputs(1, 2, 3) == 3);
check('recursion', fact(5) == 120);

%% Errors
try
    error('beam:tooLong', 'Span %d m is too long', 40);
catch err
    check('error with an identifier', strcmp(err.identifier, 'beam:tooLong'));
    check('formatted message', strcmp(err.message, 'Span 40 m is too long'));
end
ok = false;
try
    x = [1 2 3];
    y = x(5);
catch
    ok = true;
end
check('index out of range is caught', ok);

function [m, s] = stats(x)
    m = mean(x);
    s = std(x);
end

function n = count_inputs(varargin)
    n = nargin;
end

function r = fact(n)
    if n <= 1
        r = 1;
    else
        r = n * fact(n - 1);
    end
end

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
