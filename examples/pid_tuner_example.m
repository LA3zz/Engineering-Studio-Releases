% PID Tuner example: tune a controller by hand and watch the step response change live.
%
% Press F5. A PID Tuner window opens for the plant below:
%   - drag the Kp, Ki and Kd sliders (or type values): the blue curve is the closed-loop step
%     response and redraws immediately; the dashed grey curve is the starting design;
%   - the panel on the right shows rise time, settling time, overshoot, final value and the
%     gain and phase margins (it says UNSTABLE in red if the loop goes unstable);
%   - Auto Tune picks gains for the chosen type (P, PI, PD, PID); Reset to Baseline goes back;
%   - Send to Workspace creates C = pid(Kp, Ki, Kd, Tf) here, so the lines at the bottom can
%     check your design.
% The same window opens from Simulation > PID Tuner... (type any plant there).
clear   % start fresh: an old variable named like a function would hide it

% Plant: a motor-like third-order lag, G(s) = 1 / (s + 1)^3
G = tf(1, [1 3 3 1]);

% Things to try in the window:
%   1. Set Ki = 0 and Kd = 0: with only Kp the output never reaches 1 (steady-state error).
%   2. Raise Kp above 8: the loop becomes unstable (Routh limit for this plant).
%   3. Add Ki: the error goes away but overshoot grows; add Kd to damp it again.
pidTuner(G)

% A starting point of your own instead of the automatic one:
% pidTuner(G, [2 0.5 1])     % [Kp Ki Kd]
% pidTuner(G, 'PI')          % auto-tuned PI controller

% After "Send to Workspace", check the design from a script:
% T = feedback(C*G, 1);
% step(T); grid on
% info = stepinfo(T)
% [Gm, Pm] = margin(C*G)
