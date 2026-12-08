%% QUICK TEST 2: text, cell arrays and structures
% Run with F5. Every line prints PASS or FAIL.
clear   % start fresh: an old variable named like a function would hide it

%% Text
name = 'Engineering Studio';
check('upper and lower', strcmp(upper('abc'), 'ABC') && strcmp(lower('ABC'), 'abc'));
check('strcat and [ ]', strcmp(['a' 'b'], strcat('a', 'b')));
check('num2str and str2double', strcmp(num2str(3.5), '3.5') && str2double('2.25') == 2.25);
check('sprintf', strcmp(sprintf('%d mm, %.2f N', 12, 3.14159), '12 mm, 3.14 N'));
parts = strsplit('a,b,c', ',');
check('strsplit and strjoin', numel(parts) == 3 && strcmp(strjoin(parts, '-'), 'a-b-c'));
check('strrep and strfind', strcmp(strrep(name, 'Studio', 'Lab'), 'Engineering Lab') && strfind(name, 'S') == 13);
check('contains, startsWith', contains(name, 'ring') && startsWith(name, 'Eng'));
check('regexp tokens', strcmp(regexp('x = 42', '\d+', 'match'){1}, '42'));
check('strtrim', strcmp(strtrim('  hi  '), 'hi'));

%% Cell arrays
c = {1, 'two', [3 4 5]};
check('cell contents with { }', strcmp(c{2}, 'two') && numel(c{3}) == 3);
check('iscell and numel', iscell(c) && numel(c) == 3);
lens = cellfun(@numel, c);
check('cellfun', isequal(lens, [1 3 3]));
check('cellfun with text', isequal(cellfun(@isempty, {'', 'a'}), [true false]));
sq = arrayfun(@(k) k^2, 1:4);
check('arrayfun', isequal(sq, [1 4 9 16]));

%% Structures
s.material = 'steel';
s.E = 200e9;
s.rho = 7850;
check('fields', isfield(s, 'E') && numel(fieldnames(s)) == 3);
s = rmfield(s, 'rho');
check('rmfield', ~isfield(s, 'rho'));
t = struct('name', 'beam', 'L', 2.5);
check('struct(...) and getfield', t.L == 2.5 && getfield(t, 'L') == 2.5);
s.inner.value = 7;
check('nested struct', s.inner.value == 7);
check('isstruct', isstruct(s) && ~isstruct(c));

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
