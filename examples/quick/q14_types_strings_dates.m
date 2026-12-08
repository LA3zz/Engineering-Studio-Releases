%% QUICK TEST 14: number classes, struct arrays, strings, dates, maps and N-D arrays
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Integer and single classes
a = uint8(200) + 100;
check('uint8 saturates at 255', a == 255 && isa(a, 'uint8'));
check('int8 division rounds', int8(-7) / 2 == -4);
check('single precision', isa(single(1) / 3, 'single'));
check('intmax', intmax('int16') == 32767);

%% Struct arrays
s = struct('name', {'beam', 'column', 'brace'}, 'load', {10, 25, 5});
check('struct array size', isequal(size(s), [1 3]));
check('s(2).name', strcmp(s(2).name, 'column'));
check('[s.load]', isequal([s.load], [10 25 5]));
[s.load] = deal(0);
check('[s.load] = deal(0)', all([s.load] == 0));
s(4).name = 'tie';
check('struct array grows', numel(s) == 4 && isempty(s(4).load));

%% Strings
t = "Engineering" + " " + "Studio";
check('string join with +', t == "Engineering Studio");
check('strlength', strlength(t) == 18);
check('string(number)', string(2.5) == "2.5");
check('char(string)', ischar(char(t)));
names = ["a", "bb", "ccc"];
check('string array', isequal(strlength(names), [1 2 3]));

%% Dates and durations
d = datetime(2026, 12, 31, 22, 0, 0);
e = d + hours(5);
check('datetime + hours', year(e) == 2027 && hour(e) == 3);
check('datetime difference', hours(e - d) == 5);
check('duration display', strcmp(char(duration(1, 30, 0)), '01:30:00'));
days7 = datetime(2026, 1, 1):days(1):datetime(2026, 1, 7);
check('date range', numel(days7) == 7);

%% containers.Map, inputParser, onCleanup
m = containers.Map();
m('steel') = 7850;
m('aluminium') = 2700;
check('Map lookup', m('steel') == 7850 && m.Count == 2);
check('Map keys sorted', isequal(keys(m), {'aluminium', 'steel'}));
check('isKey', isKey(m, 'steel') && ~isKey(m, 'wood'));
p = inputParser;
addRequired(p, 'L');
addParameter(p, 'E', 200e9);
parse(p, 3, 'E', 70e9);
check('inputParser', p.Results.L == 3 && p.Results.E == 70e9);
check('cleanup runs at the end', cleanup_demo() == 1);

%% N-D arrays
A = zeros(2, 3, 4);
A(:, :, 2) = 1;
A(2, 3, 4) = 9;
check('size of a 3-D array', isequal(size(A), [2 3 4]) && ndims(A) == 3);
check('sum along dim 3', isequal(sum(A, 3), [1 1 1; 1 1 10]));
check('squeeze', isequal(squeeze(A(2, 3, :))', [0 1 0 9]));
check('permute', isequal(size(permute(A, [3 1 2])), [4 2 3]));
[X, Y, Z] = meshgrid(1:3, 1:4, 1:5);
V = X + 10*Y + 100*Z;
check('interp3', abs(interp3(X, Y, Z, V, 1.5, 2.5, 2.5) - 276.5) < 1e-9);

function n = cleanup_demo()
    fid = fopen(fullfile(tempdir, 'q14_cleanup.txt'), 'w');
    c = onCleanup(@() fclose(fid));   %#ok<NASGU> closes the file when the function ends
    fprintf(fid, 'x');
    n = 1;
end

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
