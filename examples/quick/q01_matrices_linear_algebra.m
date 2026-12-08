%% QUICK TEST 1: matrices, indexing and linear algebra
% Run with F5. Every line prints PASS or FAIL; change a number to see a check fail.
clear   % start fresh: an old variable named like a function would hide it

%% Building matrices
A = [4 -2 1; -2 4 -2; 1 -2 4];
I = eye(3); Z = zeros(2, 3); O = ones(2); R = rand(3);
v = linspace(0, 1, 5); w = 0:0.25:1;
check('eye, zeros, ones, rand sizes', isequal(size(I), [3 3]) && isequal(size(Z), [2 3]) && all(R(:) < 1));
check('linspace equals colon range', isequal(v, w));
check('magic(4) sums', all(sum(magic(4)) == 34));

%% Indexing
B = reshape(1:12, 3, 4);
check('B(2, 3) is 8', B(2, 3) == 8);
check('B(end, end) is 12', B(end, end) == 12);
check('logical indexing', isequal(B(B > 10)', [11 12]));
B(1, :) = [];
check('deleting a row', isequal(size(B), [2 4]));
check('find', isequal(find([0 3 0 5]), [2 4]));

%% Linear algebra
b = [1; 2; 3];
x = A \ b;
check('A \ b solves A x = b', norm(A * x - b) < 1e-12);
check('det and inv', abs(det(A) * det(inv(A)) - 1) < 1e-12);
[V, D] = eig(A);
check('eig: A V = V D', norm(A * V - V * D) < 1e-10);
[L, U, P] = lu(A);
check('lu: P A = L U', norm(P * A - L * U) < 1e-12);
[Q, Rq] = qr(A);
check('qr: Q is orthogonal', norm(Q' * Q - eye(3)) < 1e-12);
Rc = chol(A);
check('chol: R'' R = A', norm(Rc' * Rc - A) < 1e-12);
s = svd(A);
check('svd and norm agree', abs(max(s) - norm(A)) < 1e-12);
check('rank and trace', rank(A) == 3 && trace(A) == 12);
check('kron', isequal(kron([1 2], [1; 1]), [1 2; 1 2]));
check('cross and dot', isequal(cross([1 0 0], [0 1 0]), [0 0 1]) && dot([1 2 3], [4 5 6]) == 32);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
