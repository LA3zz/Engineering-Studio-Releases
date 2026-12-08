%% Vibrations: a worked tour (models, modes, responses, design, rotors, beams)
% Run with F5, or section by section with Ctrl+Enter. Every model built here can be opened
% in the Vibrations window with vibapp(name) (APPS > Mechanisms > Vibrations) to draw,
% edit and animate it. Help: doc vibrations, or help <command>.
clear

%% 1. A quarter car: body on the suspension, wheel on the tyre, driven by the road
car = vibsystem('Gravity', 1);
vibmass(car, 'body', 300, [0 1.0], 'Free', 'y');   % a quarter of the car body
vibmass(car, 'wheel', 40, [0 0.4], 'Free', 'y');   % wheel, tyre and hub
vibbase(car, 'road', [0 0], 'y');          % the road moves up and down
vibspring(car, 'suspension', 'wheel', 'body', 20e3);
vibdamper(car, 'shock', 'wheel', 'body', 1500);
vibspring(car, 'tyre', 'road', 'wheel', 180e3);
md = vibmodes(car);
fprintf('Quarter car: body bounce %.2f Hz, wheel hop %.2f Hz\n', md.fn(1), md.fn(2));
vibworking(car)                            % M, C, K and each step of the solution

%% 2. How the road reaches the body (transmissibility) and a bump in the road
w = linspace(1, 120, 600);
T = vibfrf(car, w, 'road.y', {'body.y', 'wheel.y'});
figure
semilogy(T.f, T.mag); grid on
xlabel('f (Hz)'); ylabel('|y / road|'); legend('body', 'wheel'); title('Road to body')
t = linspace(0, 3, 1501);
R = vibresponse(car, t, 'Base', {'road.y', {'step', 0.05}});   % a 5 cm kerb
figure
plot(R.t, R.x); grid on; xlabel('t (s)'); ylabel('m'); legend(R.labels); title('5 cm step')

%% 3. Softer shock absorber? Sweep its value and watch the modes and their damping
S = vibsweep(car, 'shock', 'c', linspace(300, 4000, 30), 2);
figure
subplot(2, 1, 1); plot(S.values, S.fn); grid on; ylabel('f (Hz)'); title('vibsweep')
subplot(2, 1, 2); plot(S.values, S.zeta); grid on; ylabel('\zeta'); xlabel('c (N s/m)')

%% 4. A machine at resonance and a tuned vibration absorber (Den Hartog)
A = absorberdesign(50, 2e5, 2.5);          % 50 kg machine on 200 kN/m, 2.5 kg absorber
fprintf('Absorber: k2 = %.0f N/m, c2 = %.1f N s/m, peak %.1f x static\n', A.k2, A.c2, ...
        A.peak);

%% 5. Rotating machinery: whirling speeds of a shaft with three discs
Cs = critspeed(1.2, 210e9 * 7.85e-7, [12 20 12], [0.3 0.6 0.9]);   % 63 mm steel shaft
fprintf('First critical speed %.0f rpm (Dunkerley %.0f, Rayleigh %.0f)\n', Cs.rpm(1), ...
        Cs.dunkerley * 60 / (2*pi), Cs.rayleigh * 60 / (2*pi));
Hz = holzer([0.8 0.3 1.5], [4e4 2.5e4]);  % engine, gearbox, load on two shafts
fprintf('Torsional modes: %s Hz\n', mat2str(Hz.fn', 4));

%% 6. Continuous members: a cantilever with a tip mass, exact and finite elements
L = 0.8; E = 70e9; b = 0.03; h = 0.004; rho = 2700;   % aluminium strip
I = b * h^3 / 12; rhoA = rho * b * h;
B = beammodes(L, E, I, rhoA, 4, 'Ends', 'fixed-free', 'TipMass', 0.05);
B0 = beammodes(L, E, I, rhoA, 4, 'Ends', 'fixed-free');
fprintf('Cantilever: %.2f Hz bare, %.2f Hz with 50 g at the tip\n', B0.fn(1), B.fn(1));
for ne = [2 4 8 16]
    wf = femodes('beam', L, E * I, rhoA, ne, 'fixed-free', 2);
    fprintf('  %2d elements: f1 error %.2e, f2 error %.2e\n', ne, ...
            abs(wf(1) / B0.wn(1) - 1), abs(wf(2) / B0.wn(2) - 1));
end
figure
plot(B.x, B.shapes); grid on; xlabel('x (m)'); title('Mode shapes with a tip mass')
legend(compose('%.1f Hz', B.fn))
H = contfrf(B0, L, L, 2*pi*linspace(1, 400, 2000), 0.01);   % tip receptance
figure
semilogy(linspace(1, 400, 2000), abs(H)); grid on; xlabel('f (Hz)'); ylabel('m/N')
title('Tip receptance of the bare strip')

%% 7. A guitar string plucked at a quarter of its length
S6 = stringmodes(0.65, 70, 0.0012, 40);
u0 = 0.003 * min(S6.x / 0.1625, (0.65 - S6.x) / (0.65 - 0.1625));
[U, x] = contresponse(S6, linspace(0, 2 / S6.fn(1), 9), u0, 0);
figure
plot(x, U); grid on; xlabel('x (m)'); title('Plucked string over one period')

%% 8. Machine condition: a 1800 rpm fan with unbalance and a bearing fault
fs = 20000; t = (0:1/fs:1-1/fs)';
a = 4.5e-3*sqrt(2)*2*pi*30*cos(2*pi*30*t);                 % 4.5 mm/s RMS at 1X
B = bearingfreq(9, 7.94, 39.04, 1800);                       % BPFO = 107.5 Hz
for k = 0:floor(B.BPFO) - 1                                  % outer-race impacts
    s = t >= k / B.BPFO;
    a(s) = a(s) + 6*exp(-900*(t(s) - k/B.BPFO)).*sin(2*pi*3000*(t(s) - k/B.BPFO));
end
V = vibmeasure(a, fs, 'RPM', 1800, 'Machine', 'class II');
fprintf('Velocity %.2f mm/s RMS: zone %s (%s)\n', V.v_rms, V.zone, V.zone_text);
[f, A] = envspectrum(a, fs, [2000 4000]);
figure
keep = f < 600;
plot(f(keep), A(keep)); grid on; xlabel('f (Hz)'); title('Envelope spectrum')
hold on; plot([B.BPFO B.BPFO], [0 max(A(keep))], 'r--'); hold off
