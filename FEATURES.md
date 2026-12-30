# Engineering Studio: features (version 1.1.0)

An offline, MATLAB-style desktop environment for engineering students. You write `.m`
scripts, run them with F5, and get MATLAB-like output, figures and engineering tools. It runs
entirely on your computer, with no licence server and no internet connection needed.

![Plots added in 0.9.0: imagesc, barh, patch and rectangle, pcolor](docs/images/plots-0.9.0.png)

## Contents
- [The MATLAB-style language](#the-matlab-style-language)
- [The desktop](#the-desktop)
- [Mathematics](#mathematics)
- [Plotting](#plotting)
- [Control systems](#control-systems)
- [Simulation (Simulink-style block diagrams)](#simulation-simulink-style-block-diagrams)
- [Engineering toolboxes](#engineering-toolboxes)
- [Finite elements](#finite-elements)
- [CAD Studio](#cad-studio)
- [Dynamics](#dynamics)
- [Fluids, Heat Transfer and 3-D Piping](#fluids-heat-transfer-and-3-d-piping)
- [Vibrations](#vibrations)
- [Machines: mechanisms, gears and cams](#machines-mechanisms-gears-and-cams)
- [Property Tables](#property-tables)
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
- **Tables:** `table`, `readtable`, `writetable`, `groupsummary`, joins, `sortrows`, `varfun`.
- **Workspaces:** `global`, `persistent`, `eval`, `evalin`, `assignin`, `narginchk`.
- **Types:** `int8` ... `uint64` and `single` (saturating arithmetic), `string`, `datetime` /
  `duration`, struct arrays, N-D arrays, RGB images (`imread`, `imshow`, `imwrite`),
  `containers.Map`, `inputParser`, `onCleanup`.
- **Interaction:** `input`, `keyboard`, `inputdlg`, `msgbox`, `questdlg`, `listdlg`,
  `uigetfile`, `ginput`.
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
- **Themes:** light, dark, Soft Dark, MATLAB-style and your own (a ready Orange Accent
  theme is in `examples/themes`).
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
- **Differential equations:** `ode45`, `ode23`, `ode15s`, `ode113`, with `odeset` options;
  boundary-value and delay problems with `bvp4c`, `bvp5c`, `dde23`, and `pdepe`; `Events` and `deval`.
- **Curve fitting:** `fit`, `fittype`, `confint`, `predint`, `fitlm`.
- **Optimisation:** `fminsearch`, `fmincon`, `linprog`, `lsqcurvefit`, `lsqnonlin`,
  `lsqnonneg`.
- **Interpolation:** `interp1`, `interp2`, `interpn`, `griddata`, `spline`, `pchip`.
- **Statistics:** distributions (`normpdf`, `normcdf`, `tinv`, `chi2cdf`, ...), t-tests,
  `corrcoef`, regression, `histcounts`.
- **Signal processing:** `fft`, `filter`, `filtfilt`, `butter`, `freqz`, `findpeaks`,
  `pwelch`, `spectrogram`.
- **Special functions:** `erf`, `gamma`, `beta`, Bessel functions, `airy`, `legendre`,
  elliptic integrals.
- **Symbolic maths:** `syms`, `diff`, `int`, `limit`, `taylor`, `solve`, `dsolve`,
  `laplace`, `simplify`, `vpa`.
- **Step-by-step solving:** `solvesteps` prints the worked steps for equations.

## Plotting

- **2-D plots:**
  - Lines and markers: `plot`, `scatter`, `stem`, `stairs`, `errorbar`, log plots.
  - Bars and areas: `bar`, `barh`, `area` (grouped and stacked).
  - Distributions and charts: `histogram`, `pie`, `boxplot`.
  - Fields and images: `quiver`, `imagesc`, `pcolor`.
  - Shapes: `patch`, `fill`, `rectangle`, `line`.
  - Others: `polarplot`, `fplot`, `fimplicit`, `fcontour`, `yyaxis`, `annotation`.
- **3-D plots:** `surf`, `mesh`, `plot3`, `scatter3`, `contour`, `contourf`, `fsurf`, `fmesh`
  and `fplot3`. They are
  drawn by the graphics card, so turning and zooming stay smooth.
- **Layout and labels:** `subplot`, `tiledlayout`, TeX labels such as `\theta_1` and
  `m/s^2`, legends, colormaps and `colorbar`.
- **Animation:** `drawnow`, `animatedline`, `hgtransform`, `getframe` / `movie`.
- **Export:** PNG, SVG, PDF and animated GIF.
- **Figure window:** edit titles, labels, limits and lines in the window itself; the
  Window menu lists all open figures.

## Control systems

- **Building and analysing models:**
  - Models: `tf`, `zpk`, `ss`, `feedback`, `c2d`, `d2c`, `pade`, with time delays and several
    inputs and outputs.
  - State-space design: `place`, `lqr`, `kalman`.
  - Analysis: `pole`, `damp`, `stepinfo`, `margin`.
- **Response plots:** `step`, `impulse`, `lsim`, `bode`, `nyquist`, `rlocus`, `pzmap`.
- **PID design:** `pid` (continuous and discrete) and `pidtune`.
- **Interactive PID Tuner:** drag Kp, Ki and Kd and watch the step response, overshoot,
  settling time and margins update live.
- **Control System Designer:** drag poles, zeros and the gain on the root locus and Bode plots.
- **Control Lab:** tune a drone, rocket, robot and more live in 3-D: 16 scenes and 54 missions.
- **System identification:** `iddata`, `arx`, `tfest`, `compare` fit transfer functions to
  measured data.

## Simulation (Simulink-style block diagrams)

- **Building models:** a drag-and-drop block library, wiring, parameter dialogs, scopes and
  subsystems.
- **Blocks:**
  - Sources and sinks, including signal generator, chirp and noise.
  - Math and logic.
  - Continuous and discrete, including discrete PID.
  - Nonlinear: rate limiter, backlash, friction.
  - Lookup tables, Mux/Demux, transport delay.
- **State charts and physical networks:** electrical, rotational, translational, hydraulic and
  thermal.
- **Linearise a model** and tune it in the PID Tuner.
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
- **Formula database:** 511 engineering formulas in 14 subjects (including aerospace,
  manufacturing, chemical, civil and materials). Search them, then solve for any variable
  with units; star favourites (APPS > Formula Database).

## Finite elements

- **3-D, with MATLAB PDE Toolbox commands:**
  - Problems: static stress, and steady or transient heat conduction.
  - Geometry: boxes, cylinders or imported STL parts.
  - Commands: `createpde`, `generateMesh`, `solve`, `pdeplot3D`, and more.
  - Natural frequencies and mode shapes: `createpde('structural', 'modal-solid')`.
  - Import: `importGeometry` reads STL, OBJ, STEP and IGES; CAD Studio sends parts here.
  - Large models: up to about 2 million nodes (multigrid solver).
  - Results are checked against beam and fin theory.
- **2-D:** trusses, frames and plates, with stress contour plots.

## CAD Studio

- **Sketches with the mouse:** snapping, relations and dimensions; live previews; Sweep, Loft,
  Rib, Draft and Wrap; motion studies with motors.
- **Parts from a history of steps:** boxes, cylinders, spheres, cones and tori; sketches;
  extrude, revolve, union, cut, fillet, chamfer, shell, holes (counterbored, countersunk,
  tapped M2-M30), mirror and patterns. Change any step and the later steps run again.
- **Assemblies:** mates (coincident, distance, concentric, gear), Assembly > Turn,
  exploded view, bill of materials, involute spur, helical, ring and rack gears.
- **2-D drawings:** views with hidden lines, dimensions with tolerances, section views,
  PDF / SVG / DXF export and a tolerance stack-up.
- **Files:** STEP, IGES and STL; **Send to FEA** and **Send to Vibrations**.
- About 40 `cad*` script commands (`cadbox`, `cadextrude`, `cadfillet`, `cadmate`, ...).

## Dynamics

- **Projectiles** with drag, spin and wind, and aiming at a target.
- **Linked bodies:** joints, motors, springs, cables, muscles and soft bodies, with ready scenes
  such as robots, a chain and a cloth.
- **Vehicle:** four ready cars and test manoeuvres, or drive from the keyboard or a gamepad.
- **Crash:** estimates against a wall, barrier, pole or another car. For learning, not for
  safety work.
- **Challenges and collisions:** 20 challenges scored with stars; spheres and boxes that bounce,
  slide and stack.
- Script commands such as `projectile`, `dynsim`, `vehicle` and `crash`.

## Fluids, Heat Transfer and 3-D Piping

- **Fluids:** pipe systems with pumps, pipe networks, ducts and flow meters.
- **Heat Transfer:** walls, insulation, fins, cooling, heat exchangers, radiation, heated pipes
  and 2-D conduction.
- **3-D Piping:** build a system with valves, pumps, turbines and tanks, and see the flow,
  pressure and temperature change as you move a slider.

## Vibrations

- **Draw a model** of masses, discs, pulleys, springs, dampers, ropes, contacts and loads,
  in 2-D or 3-D.
- **Results on every change:** natural frequencies, animated mode shapes, time response,
  FRF and transmissibility, static deflections.
- **Extras:** 18 textbook presets, the working shown step by step, vibration absorbers,
  parameter sweeps, measured data overlays, GIF / MP4 export, continuous systems, rotor
  critical speeds and balancing, machine-condition checks.
- About 60 script commands (`vibsystem`, `vibmodes`, `vibfrf`, `beammodes`, ...).

## Machines: mechanisms, gears and cams

One **Machines window** (APPS > Machines) with an app switcher and a 2-D / 3-D toggle, and 26
example models in `examples/models`.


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
- **3-D gears:** spur, helical, internal, rack, bevel and worm pairs; tooth contact, mesh
  stiffness and transmission error; AGMA and Lewis strength; gear trains, planetary sets
  and differentials; non-circular gears.
- **More:** spatial linkages and linkage synthesis, barrel and end cams in 3-D, Geneva
  wheels and cam indexers.

## Property Tables

- Real-fluid data (CoolProp) for steam, air and refrigerants: any two of T, p, h, s, u, v,
  x give every property; saturation and superheated tables.
- T-s, h-s, p-h and psychrometric charts; Rankine, refrigeration and Brayton cycles; the
  Moody diagram.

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

**Quick feature tests:** [`examples/quick`](examples/quick) has 35 short scripts, one per
area (from matrices, text, ODEs and plots to vibrations, cams, gears, property tables, CAD
and FEA). Open one and press F5: each command prints `PASS` or `FAIL`. Its
[README](examples/quick/README.md) lists the commands each script covers.

## What is not available yet

- **FEA:** one linear isotropic material per part; no thermal stress or radiation; no
  mode-shape animation yet.
- **Language:** no `classdef`; `std` / `var` do not take `'omitnan'`; `datetime` and `containers.Map` are not saved to
  .mat files; no time zones.

The full manual is in [docs/Engineering_Studio_User_Manual.pdf](docs/Engineering_Studio_User_Manual.pdf).
