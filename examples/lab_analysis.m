% Lab analysis: uncertainty of a calculated value, line fit with statistics, report.
clear   % start fresh: an old variable named like a function would hide it

% 1. Resistance R = V / I from a voltage and a current measurement
f = @(p) p(1) / p(2);
r = uncertainty(f, [5.00 0.250], [0.05 0.004]);
R = r.value
uR = r.u
U = r.U

% 2. Spring constant from force against extension (slope of the line)
x = [0.1 0.2 0.3 0.4 0.5 0.6];
F = [0.98 2.05 2.96 4.04 5.01 5.97];
s = regsummary(x, F);
k = s.coefficients(1)
sk = s.stderr(1)
ci = s.ci
r2 = s.r2
resid = s.residuals

% 3. Export both results (uncomment to write the report into the current folder)
% labreport('lab_report.html', 'Title', 'Lab 3', 'Uncertainty', r, 'Regression', s);
% labreport('lab_report.xlsx', 'Uncertainty', r, 'Regression', s);
