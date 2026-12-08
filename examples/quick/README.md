# Quick feature tests

Thirty-five short scripts, one per area of the app. Open one and press F5: every check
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
| q13_animation_hgtransform.m | `hgtransform`, `makehgtform`, `newplot`, `axis off`, `h.YData = ...`, `delete(h)` |
| q14_types_strings_dates.m | `int8`...`uint64`, `single`, struct arrays, `"strings"`, `datetime`/`duration`, `containers.Map`, `inputParser`, `onCleanup`, 3-D arrays, `interp3` |
| q15_plots_images_solvers.m | `yyaxis`, `annotation`, `fimplicit`, `fsurf`, `imread`/`imwrite`/`imshow`, `getframe`/`movie`, `bvp4c`, `dde23`, `pdepe` |
| q16_vibrations.m | `vibsystem` models, `vibmodes`, `vibresponse`, `vibfrf`, absorber and isolator design, presets, `vibworking`, `holzer`, `critspeed`, `jeffcott`, `beammodes`, `stringmodes`, `beambuckling`, `femodes`, `vibsweep` |
| q17_cam_design.m | modified trapezoid, modified sine and spline cam laws, `cambase` (smallest base circle), `camstress` (Hertz stress and life), `camexport` (DXF, STL, CSV) |
| q18_cam_dynamics.m | `camdynamics` (elastic follower, jump, residual vibration), polydyne cams, `valvetrain` presets, the vibration model |
| q19_geneva_indexing.m | `geneva` (external and internal wheels, textbook peaks, entry jump, driver torque), `indexcam` against a Geneva |
| q20_gear_strength.m | `gearrating` (AGMA bending and contact, Shigley example 14-4, load scaling, helical) and `gearcheck` |
| q21_gear_trains.m | `gearratio` (designer, reverted), `geartrain`, `planetary` (Willis, assembly), `differential` |
| q22_worm_noncircular.m | `wormdrive` (Shigley example 13-10, self-locking) and `noncircular` (elliptical and oval gears) |
| q23_spectrum_shafts.m | `gearspectrum` (mesh, sidebands, hunting tooth), `shaftloads`, `shaftsize` (DE-Goodman), `bearingpick`, `bearinglife` |
| q24_property_tables.m | `fluidstate`, `fluidprop`, `sattable`, `suptable`, `tableinterp`, `fluidcrit` (steam tables, R134a, CoolProp) |
| q25_charts_psychro.m | `fluidchart` (T-s, p-h lines on their properties), `moistair`, `airmix`, `aircool` (ASHRAE psychrometrics) |
| q26_cycles_moody.m | `rankine` (Moran 8.1, 8.4 reheat), `refcycle`, `moodypoint` (Colebrook, laminar) |
| q27_synthesis_vibration.m | `fgsynth` (log10 generator), `motionsynth`, `vibmeasure` (ISO 10816), `bearingfreq`, `envspectrum`, `isozone` |
| q28_cad.m | `cadbox`, `cadcut`, `cadextrude`, `cadrevolve`, `cadprofile`, `cadfillet`, `cadchamfer`, `cadshell`, `cadmirror`, `cadmass`, STEP files, `matprops` |
| q29_modeller.m | `cadhole`, `cadpattern`, `cadopen` (a CAD Studio `.escad` model) |
| q30_cad_send.m | `cadgeometry` (a CAD part in the 3-D FEA), `cadsolids` (split a multi-body file) |
| q35_fea_import.m | importing part files for FEA: `importGeometry` with STL / OBJ (`'Units', 'mm'`), STEP and IGES |
| q34_gears_vibration.m | gears as solids: `cadgear` (spur, helical, ring, rack, meshing), `cadvib` |
| q33_tapped_holes.m | tapped holes: `cadhole(part, [x y z], 'M8')` (tap-drill sizes) |
| q32_assembly.m | assemblies: `cadmate` (coincident, distance, concentric), `cadbom` |
| q31_modal.m | natural frequencies: `createpde('structural', 'modal-solid')`, `solve` with `FrequencyRange` / `ModeCount`, mode shapes |

The test suite runs all of them (`tests/toolboxes/test_examples_run.py`) and fails on
any `FAIL` line, so they stay working from release to release.
