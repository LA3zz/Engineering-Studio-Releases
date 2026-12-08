%% QUICK TEST 16: vibrations - models, modes, responses, design, rotors, continuous
% Run with F5. Figures open; every line prints PASS or FAIL.
% The same models can be drawn and animated in APPS > Mechanisms > Vibrations
% (vibapp(sys) opens the window with a model built here).
clear   % start fresh: an old variable named like a function would hide it

%% A two-mass chain: matrices and modes against the hand calculation
sys = vibsystem('Gravity', 0);
vibmass(sys, 'm1', 2, [1 0]);
vibmass(sys, 'm2', 1, [2 0]);
vibspring(sys, 'k1', 'ground', 'm1', 3000, 'At', [0 0; 1 0]);
vibspring(sys, 'k2', 'm1', 'm2', 1000);
[M, C, K] = vibmatrices(sys);
check('vibmatrices', isequal(M, diag([2 1])) && isequal(K, [4000 -1000; -1000 1000]));
md = vibmodes(sys);
w = sqrt(sort(eig(K, M)));
check('vibmodes = eig(K, M)', max(abs(md.wn - w)) < 1e-9);

%% Free and forced responses
vibdamper(sys, 'c1', 'ground', 'm1', 4, 'At', [0 0; 1 0]);
t = linspace(0, 2, 801);
R = vibresponse(sys, t, 'X0', [0.01 0]);
check('vibresponse decays', abs(R.x(end, 1)) < 0.01);
H = vibfrf(sys, linspace(1, 60, 400), 'm1.x', 'm2.x');
[~, ipk] = max(H.mag(1, :));
check('vibfrf peak at a natural frequency', min(abs(H.w(ipk) - md.wn)) < 0.5);
figure
subplot(2, 1, 1); plot(R.t, R.x(:, 1)); grid on; title('m1 after a 1 cm push')
subplot(2, 1, 2); semilogy(H.w, H.mag(1, :)); grid on; title('FRF m1 -> m2'); xlabel('w (rad/s)')

%% Single-degree design tools
A = absorberdesign(10, 1000, 0.5);   % absorber mass 5 % of the main mass
check('absorberdesign tuned near f = 1/(1 + mu)', abs(A.f - 1/1.05) < 1e-9);
I = isolatordesign(2, 50, 0.1, 0.05);
check('isolatordesign transmissibility', I.T <= 0.1 + 1e-9);

%% Presets and the working
s2 = vibpreset('Simple pendulum');   % a 1.5 m pendulum
m2 = vibmodes(s2);
check('vibpreset pendulum sqrt(g/L)', abs(m2.wn(1) - sqrt(9.81/1.5)) < 1e-6);
txt = vibworking(sys);
check('vibworking shows M and K', contains(txt, 'M =') && contains(txt, 'K ='));

%% Rotors and quick estimates
Hz = holzer([0.3 0.5], 1200);
check('holzer two discs', abs(Hz.wn(1) - 80) < 1e-9);
Cs = critspeed(1, 1000, [10 5 8], [0.25 0.5 0.8]);
check('Dunkerley < exact < Rayleigh', Cs.dunkerley < Cs.wc(1) && Cs.wc(1) < Cs.rayleigh);
J = jeffcott(10, 1e5, 20, 1e-4, 100);
check('jeffcott at the critical speed r/e = 1/(2 zeta)', abs(J.ratio - 1/(2*J.zeta)) < 1e-6);

%% Continuous systems (part 27)
B = beammodes(1, 200e9, 8.333e-10, 0.785, 4, 'Ends', 'fixed-free');
bl = sqrt(B.wn / sqrt(200e9 * 8.333e-10 / 0.785));
check('cantilever beta L = 1.8751, 4.6941', abs(bl(1) - 1.8751041) < 1e-6 ...
      && abs(bl(2) - 4.6940911) < 1e-6);
S = stringmodes(0.65, 70, 0.0012, 3);
check('string f_n = n/(2L) sqrt(T/mu)', max(abs(S.fn' - (1:3)/1.3*sqrt(70/0.0012))) < 1e-6);
P = beambuckling(2, 200e9, 1e-6, 'fixed-free');
check('Euler buckling pi^2 EI/(2L)^2', abs(P - pi^2*200e9*1e-6/16) / P < 1e-4);
wf = femodes('beam', 1, 200e9*8.333e-10, 0.785, 8, 'fixed-free', 1);
check('finite elements converge to the exact beam', abs(wf / B.wn(1) - 1) < 1e-5);
figure
plot(B.x, B.shapes); grid on; title('Cantilever mode shapes'); xlabel('x (m)')

%% Parameter sweep (part 28)
Sw = vibsweep(sys, 'k2', 'k', linspace(200, 3000, 15), 2);
check('vibsweep: frequencies rise with stiffness', all(diff(Sw.fn(:, 2)) > 0));
figure
plot(Sw.values, Sw.fn); grid on; xlabel('k2 (N/m)'); ylabel('f (Hz)'); title('vibsweep')

function check(name, ok)
    if ok
        fprintf('PASS  %s\n', name);
    else
        fprintf('FAIL  %s\n', name);
    end
end
