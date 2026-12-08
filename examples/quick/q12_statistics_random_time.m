%% QUICK TEST 12: statistics, random numbers, dates and timing
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Descriptive statistics
d = [2 4 4 4 5 5 7 9];
check('mean, median, mode', mean(d) == 5 && median(d) == 4.5 && mode(d) == 4);
check('std and var (n - 1)', abs(std(d) - 2.138089935) < 1e-8 && abs(var(d) - std(d)^2) < 1e-12);
check('max with index', isequal(nthargout(2, @max, d), 8));
check('sort descending', isequal(sort([3 1 2], 'descend'), [3 2 1]));
check('cumsum and prod', isequal(cumsum(1:4), [1 3 6 10]) && prod(1:5) == 120);
r = corrcoef(1:10, 2 * (1:10) + 1);
check('corrcoef of a straight line', abs(r(1, 2) - 1) < 1e-12);

%% Distributions
check('normcdf(1.96) is 0.975', abs(normcdf(1.96) - 0.975) < 1e-3);
check('norminv', abs(norminv(0.975) - 1.959964) < 1e-5);
check('tinv for a 95% interval, 10 dof', abs(tinv(0.975, 10) - 2.228139) < 1e-5);
check('binopdf', abs(binopdf(2, 4, 0.5) - 0.375) < 1e-12);

%% Random numbers (repeatable with rng)
rng(1); a = rand(1, 3);
rng(1); b = rand(1, 3);
check('rng makes rand repeatable', isequal(a, b));
n = randn(1, 20000);
check('randn has mean 0 and std 1', abs(mean(n)) < 0.05 && abs(std(n) - 1) < 0.05);
k = randi(6, 1, 1000);
check('randi stays in 1..6', min(k) >= 1 && max(k) <= 6);
check('randperm', isequal(sort(randperm(5)), 1:5));

%% Dates and timing
check('datestr', strcmp(datestr(datenum(2026, 12, 3), 'yyyy-mm-dd'), '2026-12-03'));
check('weekday (3 Dec 2026 is a Thursday)', weekday(datenum(2026, 12, 3)) == 5);
c = clock;
check('clock gives the year', c(1) >= 2026);
tic; pause(0.1); el = toc;
check('tic / toc measure a pause', el >= 0.09 && el < 1);

function out = nthargout(k, f, x)
    [o1, o2] = f(x);
    outs = {o1, o2};
    out = outs{k};
end

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
