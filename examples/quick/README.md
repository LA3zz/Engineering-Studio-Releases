# Quick feature tests

Twelve short scripts, one per area of the app. Open one and press F5: every check
prints `PASS  name` or `FAIL  name`, and the plot scripts also open their figures.
Each script is self-contained (its own `check` helper at the end), so you can copy a
few lines into the Command Window to try a single command.

| Script | What it tests |
|---|---|
| q01_matrices_linear_algebra.m | matrices, indexing, `\`, `inv`, `det`, `eig`, `svd`, `rank`, `norm` |
| q02_text_cells_structs.m | strings, `sprintf`, `strsplit`, `regexp`, cell arrays, structs |
| q03_control_flow_functions.m | `if`/`for`/`while`/`switch`, `try`/`catch`, anonymous and local functions |
| q04_calculus_roots_optimisation.m | `integral`, `trapz`, `fzero`, `fminsearch`, `fminbnd`, `roots`, `polyfit` |
| q05_ode_solvers.m | `ode45`, `ode23`, `ode15s`, `ode113`, `odeset` |
| q06_interpolation_fitting.m | `interp1`, `interp2`, `spline`, `polyfit`/`polyval`, least squares |
| q07_symbolic_math.m | `syms`, `diff`, `int`, `limit`, `taylor`, `solve`, `laplace`, `matlabFunction` |
| q08_plots_2d.m | `plot`, `subplot`, `scatter`, `stem`, `bar`, `barh`, `area`, `histogram`, `errorbar`, `pie`, `quiver`, `imagesc`, `contourf`, `fill`, `yline` |
| q09_animation_export.m | `animatedline`, `drawnow`, moving markers, `saveas`, `exportgraphics` |
| q10_files_data.m | `readmatrix`, `writetable`/`readtable` (CSV and Excel), `save`/`load`, `fopen`, `textscan` |
| q11_control_analysis.m | `tf`, `zpk`, `ss`, `damp`, `stepinfo`, `feedback`, `margin`, `c2d`, `step`, `bode`, `rlocus` |
| q12_statistics_random_time.m | `mean`/`std`/`var`, distributions, `rng`/`rand`/`randn`, dates, `tic`/`toc` |

The test suite runs all of them (`tests/toolboxes/test_examples_run.py`) and fails on
any `FAIL` line, so they stay working from release to release.
