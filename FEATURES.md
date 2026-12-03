# Engineering Studio: features (version 0.9.0)

An offline, MATLAB-style desktop environment for engineering students. You write `.m`
scripts, run them with F5, and get MATLAB-like output, figures and engineering tools. It runs
entirely on your computer, with no licence server and no internet connection needed.

![New plots in 0.9.0: imagesc, barh, patch and rectangle, pcolor](docs/images/plots-0.9.0.png)

## Contents
- [The MATLAB-style language](#the-matlab-style-language)
- [The desktop](#the-desktop)
- [Mathematics](#mathematics)
- [Plotting](#plotting)
- [Control systems](#control-systems)
- [Simulation (Simulink-style block diagrams)](#simulation-simulink-style-block-diagrams)
- [Engineering toolboxes](#engineering-toolboxes)
- [Finite elements](#finite-elements)
- [Mechanisms, gears and cams](#mechanisms-gears-and-cams)
- [Lab work](#lab-work)
- [Example scripts](#example-scripts)
- [What is not available yet](#what-is-not-available-yet)

## The MATLAB-style language

- **The language itself:**
  - Matrices, indexing with `end`, and `if` / `for` / `while` / `switch` / `try`.
  - Anonymous functions, structs, cell arrays and text.
  - Command syntax: `hold on`, `grid on`, `clear all`, `mkdir results`.
- **Your own functions:**
  - Local functions at the end of a script.
  - Function files: `myfunc.m` in the Current Folder, or in a folder added with `addpath`, is
    called by its name, the same as in MATLAB.
- **Errors:** `error`, `assert`, `try/catch err`, `MException`, `rethrow`.
- **Workspaces:** `eval`, `evalin`, `assignin`, `narginchk`.
- **About 800 built-in commands**, each with MATLAB's name and calling forms. They cover
  files and folders, text, dates, matrices, special functions, sets, missing data and more.
  `help name` explains any of them.

## The desktop

- **Layout and editing:**
  - MATLAB-style ribbon (HOME, APPS, PLOTS gallery), Start Page, Command Window,
    Workspace, Current Folder, Toolbox browser, Documentation.
  - Script editor with syntax highlighting, line numbers and `%%` sections (Run Section).
  - Red underlines on errors, "Did you mean ...?" hints and call tips.
  - Command Palette (Ctrl+Shift+P).
- **Debugging:** breakpoints, a `K>>` prompt inside the paused function, Continue (F5) and
  Step (F10).
- **Variables:** double-click a variable to open the Variables editor.
- **Live scripts:** Run as Live Script shows code, output and figures together.
- **Themes:** light, dark, MATLAB-style and your own.
- **Files:** save and load workspaces (`.mat`), and reopen the scripts you had open.
- **Updates:** a one-click update with a checksum check; settings and scripts are kept.

## Mathematics

- **Linear algebra:**
  - Solving: `\`, `inv`, `det`, `rank`, `rref`.
  - Decompositions: `lu`, `qr`, `chol`, `svd`, `schur`, `ldl`.
  - Eigenvalues: `eig`, including `eig(K, M)` for vibration modes.
  - Matrix functions: `expm`, `null`, `pinv`.
- **Calculus and roots:** `integral`, `integral2`, `integral3`, `fzero`, `fsolve`,
  `gradient`.
- **Differential equations:** `ode45`, `ode23`, `ode15s`, `ode113`, with `odeset` options.
- **Optimisation:** `fminsearch`, `fmincon`, `linprog`, `lsqcurvefit`, `lsqnonlin`,
  `lsqnonneg`.
- **Interpolation:** `interp1`, `interp2`, `interpn`, `griddata`, `spline`, `pchip`.
- **Statistics:** distributions (`normpdf`, `normcdf`, `tinv`, `chi2cdf`, ...), t-tests,
  `corrcoef`, regression, `histcounts`.
- **Signal processing:** `fft`, `filter`, `filtfilt`, `butter`, `freqz`, `findpeaks`,
  `pwelch`, `spectrogram`.
- **Special functions:** `erf`, `gamma`, `beta`, Bessel functions, `airy`, `legendre`,
  elliptic integrals.
- **Symbolic maths:** `syms`, `diff`, `int`, `limit`, `taylor`, `solve`, `laplace`,
  `simplify`.
- **Step-by-step solving:** `solvesteps` prints the worked steps for equations.

## Plotting

- **2-D plots:**
  - Lines and markers: `plot`, `scatter`, `stem`, `stairs`, `errorbar`, log plots.
  - Bars and areas: `bar`, `barh`, `area` (grouped and stacked).
  - Distributions and charts: `histogram`, `pie`, `boxplot`.
  - Fields and images: `quiver`, `imagesc`, `pcolor`.
  - Shapes: `patch`, `fill`, `rectangle`, `line`.
  - Others: `polarplot`, `fplot`.
- **3-D plots:** `surf`, `mesh`, `plot3`, `scatter3`, `contour` and `contourf`. They are
  drawn by the graphics card, so turning and zooming stay smooth.
- **Layout and labels:** `subplot`, `tiledlayout`, TeX labels such as `\theta_1` and
  `m/s^2`, legends, colormaps and `colorbar`.
- **Animation:** `drawnow`, `animatedline`.
- **Export:** PNG, SVG, PDF and animated GIF.
- **Figure window:** edit titles, labels, limits and lines in the window itself; the
  Window menu lists all open figures.

## Control systems

- **Building and analysing models:**
  - Models: `tf`, `zpk`, `ss`, `feedback`, `c2d`, `pade`.
  - Analysis: `pole`, `damp`, `stepinfo`, `margin`.
- **Response plots:** `step`, `impulse`, `lsim`, `bode`, `nyquist`, `rlocus`, `pzmap`.
- **PID design:** `pid` (continuous and discrete) and `pidtune`.
- **Interactive PID Tuner:** drag Kp, Ki and Kd and watch the step response, overshoot,
  settling time and margins update live.
- **System identification:** `iddata`, `arx`, `tfest`, `compare` fit transfer functions to
  measured data.

## Simulation (Simulink-style block diagrams)

- **Building models:** a drag-and-drop block library, wiring, parameter dialogs, scopes and
  subsystems.
- **55 blocks:**
  - Sources and sinks, including signal generator, chirp and noise.
  - Math and logic.
  - Continuous and discrete, including discrete PID.
  - Nonlinear: rate limiter, backlash, friction.
  - Lookup tables, Mux/Demux, transport delay.
- **Solvers:** ode45, ode23, ode15s, ode113, RK4 and Euler.
- **From scripts:** `sim('model.esmodel')`.
- **C++ code generation:** produces a fixed-step C++17 class, plus `main.cpp` and
  `CMakeLists.txt`.

## Engineering toolboxes

There are 12 toolboxes with 104 functions:

- **Mechanical:**
  - Strength: sections, stress, Mohr's circle, von Mises, buckling, beams.
  - Vibrations: single and multi-degree-of-freedom.
  - Machine elements: springs, gears, shafts.
- **Thermodynamics, fluids and heat transfer:**
  - Thermodynamics: ideal gas, processes, cycles.
  - Fluids: pipe flow, Bernoulli, pumps, drag.
  - Heat transfer: conduction, convection, radiation, fins, heat exchangers.
- **Electrical and electronics:**
  - Circuits: RLC, transients, AC and three-phase power.
  - Electronics: op-amps, filters, diodes, the 555 timer.
- **Materials and lab data:** property database, tensile tests, fatigue, composites.
- **Structures and 2-D FEA:** trusses, frames, plane-stress plates.
- **Robotics and aerospace:**
  - Robotics: DH kinematics, inverse kinematics, trajectories.
  - Aerospace: standard atmosphere, aircraft performance, rockets, orbits.
- **Gas dynamics:** isentropic flow, normal shocks, Fanno, Rayleigh and Prandtl-Meyer, with
  MATLAB's function names.
- **Engineering economics:** present and future value, IRR, depreciation, with MATLAB's
  function names.
- **Machine design:** bearing life, bolted joints, power screws, press fits, belt drives.
- **Formula database:** 146 engineering formulas. Search them, then solve for any variable
  with units (APPS > Formula Database).

## Finite elements

- **3-D, with MATLAB PDE Toolbox commands:**
  - Problems: static stress, and steady or transient heat conduction.
  - Geometry: boxes, cylinders or imported STL parts.
  - Commands: `createpde`, `generateMesh`, `solve`, `pdeplot3D`, and more.
  - Results are checked against beam and fin theory.
- **2-D:** trusses, frames and plates, with stress contour plots.

## Mechanisms, gears and cams

- **Linkage solver:**
  - Mechanisms: four-bars, slider-cranks, six-bars, gear pairs, planetary trains, rack and
    pinion, or your own linkage.
  - Results: animation, point paths, velocity and acceleration graphs, joint and gear tooth
    forces, input torque.
  - Friction: Coulomb friction in pins and sliders.
- **Cam Designer:**
  - Motion laws: cycloidal, harmonic, 3-4-5, 4-5-6-7 and uniform.
  - Followers: roller, knife-edge, flat-faced or oscillating.
  - Results: profile, pressure angle, curvature, follower force and camshaft torque, with
    warnings for undercut and follower jump.
- **Gear loads:** `gearforces` for spur, helical and bevel gears.

## Lab work

- **Measured data:** read CSV and Excel files with `readmatrix`, `readtable` and
  `textscan`.
- **Analysis:** uncertainty propagation (`uncertainty`) and regression with confidence
  intervals (`regsummary`).
- **Reports:** `publish('lab.m', 'pdf')` turns a script into an HTML, PDF or Word report with
  code, output, equations and figures.
- **Parameter studies:** `sweep` and `sensitivity`, then optimise the design with
  `fmincon`.

## Example scripts

The [`examples`](examples) folder (also on the Start Page) has a worked example for each
area. `full_feature_test.m` checks every feature, and `matlab_basics.m` shows files,
function files, `textscan`, errors and the new plots.

**Quick feature tests:** [`examples/quick`](examples/quick) has 12 short scripts, one per
area (matrices, text and structs, control flow, calculus and optimisation, ODEs,
interpolation, symbolic maths, 2-D plots, animation and export, files, control systems,
statistics). Open one and press F5: each command prints `PASS` or `FAIL`. Its
[README](examples/quick/README.md) lists the commands each script covers.

## What is not available yet

- **Planned for 0.10:**
  - Types: struct arrays; integer, `single` and `string` types; `datetime`.
  - Plotting and interaction: `yyaxis`, `getframe`/`movie`, `ginput`, dialog boxes.
- **Not possible yet:** arrays are 2-D, so N-D arrays, `interp3` and RGB images are not
  available.

The full manual is in [docs/Engineering_Studio_User_Manual.pdf](docs/Engineering_Studio_User_Manual.pdf).
