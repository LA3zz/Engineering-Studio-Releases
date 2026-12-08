%% Basic MATLAB functions: files, function files, errors, text and plots (0.9.0)
% Run with F5. Everything is written to a temporary folder and removed at the end.
clear   % start fresh: an old variable named like a function would hide it

%% Files and folders
work = fullfile(tempdir, 'es_basics_demo');
if ~isfolder(work), mkdir(work); end
[folder, name, ext] = fileparts(fullfile(work, 'data.csv'));
fprintf('folder: %s\nfile:   %s%s\n', folder, name, ext);

fid = fopen(fullfile(work, 'data.csv'), 'w');
fprintf(fid, 'time,force,label\n');
fprintf(fid, '%g,%g,%s\n', 0, 1.5, 'start');
fprintf(fid, '%g,%g,%s\n', 1, 2.5, 'mid');
fprintf(fid, '%g,%g,%s\n', 2, 2.0, 'end');
fclose(fid);

fid = fopen(fullfile(work, 'data.csv'));
C = textscan(fid, '%f %f %s', 'Delimiter', ',', 'HeaderLines', 1);
fclose(fid);
t = C{1}; F = C{2}; labels = C{3};
disp(compose('t = %g s: F = %.1f N', [t F]))

%% Function files on the path
fid = fopen(fullfile(work, 'spring_force.m'), 'w');
fprintf(fid, 'function F = spring_force(k, x)\n%%SPRING_FORCE Hooke''s law.\nF = k .* x;\nend\n');
fclose(fid);
addpath(work);
fprintf('spring_force(200, 0.05) = %g N\n', spring_force(200, 0.05));
rmpath(work);

%% Errors with identifiers
try
    ME = MException('demo:tooBig', 'Load %d N exceeds the limit', 5000);
    throw(ME);
catch err
    fprintf('Caught %s: %s\n', err.identifier, err.message);
end

%% Matrices and special functions
M = magic(4);
fprintf('magic(4): every row, column and diagonal sums to %d\n', sum(M(1, :)));
fprintf('erf(1) = %.6f, gamma(5) = %g, besselj(0, 1) = %.6f\n', erf(1), gamma(5), besselj(0, 1));

%% Plots
figure;
subplot(2, 2, 1); imagesc(M); colorbar; title('imagesc(magic(4))');
subplot(2, 2, 2); barh([3 5 2]); title('barh');
subplot(2, 2, 3); pcolor(peaks(12)); title('pcolor(peaks)');
subplot(2, 2, 4); patch([0 1 0.5], [0 0 1], 'c'); hold on;
rectangle('Position', [0.6 0.1 0.3 0.3], 'Curvature', [1 1], 'FaceColor', 'y');
axis equal; title('patch and rectangle');

%% Clean up
delete(fullfile(work, '*.*'));
rmdir(work);
disp('Done.')
