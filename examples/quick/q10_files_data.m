%% QUICK TEST 10: reading and writing data files
% Run with F5. Everything is written to a temporary folder.
clear   % start fresh: an old variable named like a function would hide it

folder = fullfile(tempdir, 'es_quick_files');
if ~isfolder(folder), mkdir(folder); end

%% CSV with numbers only
M = [1 2 3; 4 5 6];
writematrix(M, fullfile(folder, 'm.csv'));
check('writematrix / readmatrix', isequal(readmatrix(fullfile(folder, 'm.csv')), M));

%% Table with headers (CSV and Excel)
T.time = [0; 1; 2];
T.force = [1.5; 2.5; 2.0];
writetable(T, fullfile(folder, 'test.csv'));
R = readtable(fullfile(folder, 'test.csv'));
check('writetable / readtable (CSV)', isequal(R.force, T.force));
writetable(T, fullfile(folder, 'test.xlsx'));
X = readtable(fullfile(folder, 'test.xlsx'));
check('writetable / readtable (Excel)', isequal(X.time, T.time));

%% MAT files: save and load variables
a = 42; b = 'text'; c = magic(3);
save(fullfile(folder, 'vars.mat'), 'a', 'b', 'c');
clear a b c
load(fullfile(folder, 'vars.mat'));
check('save / load', a == 42 && strcmp(b, 'text') && isequal(c, magic(3)));
S = load(fullfile(folder, 'vars.mat'));
check('S = load(...) returns a struct', S.a == 42);

%% Text files
fid = fopen(fullfile(folder, 'log.txt'), 'w');
fprintf(fid, 'line %d\n', 1:3);
fclose(fid);
lines = strsplit(strtrim(fileread(fullfile(folder, 'log.txt'))), newline);
check('fopen / fprintf / fileread', numel(lines) == 3 && strcmp(lines{3}, 'line 3'));
C = textscan(sprintf('1,2\n3,4'), '%f %f', 'Delimiter', ',');
check('textscan', isequal(C{2}', [2 4]));

%% Folder listing
files = dir(folder);
check('dir lists the files', numel(files) >= 5);
fprintf('Files are in %s\n', folder);

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
