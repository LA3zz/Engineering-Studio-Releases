% Equation solver with steps: solvesteps prints the worked steps.
% Linear, quadratic (complex roots too) and linear systems of up to 4 unknowns get real steps;
% anything else is solved without steps. Every solution is checked by substitution.
clear   % start fresh: an old variable named like a function would hide it

solvesteps('2*x + 3 = x - 5', 'x');
solvesteps('2*x^2 - 3*x - 2 = 0', 'x');
solvesteps('x^2 + 2*x + 5 = 0', 'x');
solvesteps({'2*x + y = 5', 'x - y = 1'}, {'x', 'y'});
solvesteps({'y + z = 3', '2*x + y = 4', 'x + 2*y - z = 4'}, {'x', 'y', 'z'});

% With an output argument the solution comes back like solve (here a struct):
S = solvesteps({'2*x + y = 5', 'x - y = 1'}, {'x', 'y'});
x1 = double(S.x)
y1 = double(S.y)