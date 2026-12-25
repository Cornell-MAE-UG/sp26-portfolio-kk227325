%% Solve spherical gyropendulum system

clear

%% Setup

% declare constants, time-dependent coordinate variables and derivatives
syms m R l g r theta F_x F_y F_z real
syms th(t) phi(t) psi(t)
syms thv thdv thddv phiv phidv phiddv psiv psidv psiddv
thd = diff(th, t);   thdd  = diff(thd, t);
phid = diff(phi, t);  phidd = diff(phid, t);
psid = diff(psi, t);  psidd = diff(psid, t);
c = [th, phi, psi;
    thd, phid, psid;
    thdd, phidd, psidd];
cv = [thv, phiv, psiv;
    thdv, phidv, psidv;
    thddv, phiddv, psiddv];

function expr = sub_symfun_to_var(expr, c, cv)
% Converts time-dependent symfuncs to symbolic variables for solving
% c : matrix of symfun coords, e.g. th(t), phi(t), thd, etc.
% cv : matrix of coordinate sym vars, e.g. thv, phiv, psidv, etc.
    expr = formula(expr);
    c = formula(c);
    for k = numel(c):-1:1
        expr = subs(expr, c(k), cv(k));
    end
end

function expr = sub_var_to_symfun(expr, c, cv)
% Converts symbolic vars to time-dependent symfuncs for differentiating
% c : matrix of symfun coords, e.g. th(t), phi(t), thd, etc.
% cv : matrix of coordinate sym vars, e.g. thv, phiv, psidv, etc.
    expr = formula(expr);
    c = formula(c);
    for k = numel(c):-1:1
        expr = subs(expr, cv(k), c(k));
    end
end

% define direction cosine matrices for body 3-2-3 rotation, I->C->S->B
rot_1 = [cos(th)  sin(th) 0;
         -sin(th) cos(th) 0;
         0        0       1];
rot_2 = [cos(phi) 0 -sin(phi);
         0        1 0;
         sin(phi) 0 cos(phi)];
rot_3 = [cos(psi)  sin(psi) 0;
         -sin(psi) cos(psi) 0;
         0         0        1];
rot_I_to_S = rot_2*rot_1;
rot_S_to_I = rot_I_to_S.';
rot_I_to_B = rot_3*rot_I_to_S;
rot_B_to_I = rot_I_to_B.';

% angular velocities
I_omega_C = [0; 0; thd];
C_omega_S = [0; phid; 0];
S_omega_B = [0; 0; psid];
I_omega_S_C = I_omega_C + C_omega_S; % C-frame coordinates
I_omega_S_S = rot_2 * I_omega_S_C; % convert to S-coordinates
I_omega_B_S = I_omega_S_S + S_omega_B; % S-frame coordinates
I_omega_B_I = rot_S_to_I * I_omega_B_S; % convert to I-coordinates

%% Find equations of motion

% kinematics of point G rel O
r_G_S = [0; 0; l]; % in S-frame coordinates
r_G_I = rot_S_to_I * r_G_S; % in I-coordinates

% take I-frame derivatives, in I-coordinates
I_v_G_I = diff(r_G_I, t);
I_a_G_I = diff(I_v_G_I, t);

% derive moment of inertia tensor
r_dm_G_S_var = [r*cos(theta); r*sin(theta); 0]; % r dm/G in S coordinates
density = m/(pi*R^2);
I_G_S = int(int((norm(r_dm_G_S_var)^2.*eye(3)-r_dm_G_S_var*r_dm_G_S_var.')...
    *density*r, r,0,R), theta,0,2*pi); % moment of inertia abt G
I_G_I = rot_S_to_I * I_G_S * rot_I_to_S;

% derive derivative of angular velocity about O
% h_G, angular momentum of disk spinning in I
I_h_G_I_func = I_G_I * I_omega_B_I;
% h_G/O, angular momentum of point G about O in I
I_h_G_O_I_func = m*cross(r_G_I, I_v_G_I);
% total angular momentum, h_O = h_G + h_G/O in I
I_h_O_I_func = I_h_G_I_func + I_h_G_O_I_func;
% dh_O/dt, derivative of angular velocity to use in Euler's 2nd Law
I_hd_O_I_func = diff(I_h_O_I_func, t);

% derive net moment about O, I-coordinates
F_g_I = [0; 0; -m*g]; % gravity force in I-coordinates
M_O_I = cross(r_G_I, F_g_I);

% Euler's 2nd Law about O
eulerSecondLaw_func = I_hd_O_I_func - M_O_I;
eulerSecondLaw_var = sub_symfun_to_var(eulerSecondLaw_func, c, cv);
[A, b] = equationsToMatrix(eulerSecondLaw_var==0, [thddv, phiddv, psiddv]);
eom = simplify(A \ b);
thddv_sol = sub_var_to_symfun(eom(1), c, cv);
phiddv_sol = sub_var_to_symfun(eom(2), c, cv);
psiddv_sol = sub_var_to_symfun(eom(3), c, cv);

%% Solve for reaction forces

% derive net force
F_net_I = F_g_I + [F_x; F_y; F_z]; % net force

% Euler's 1st Law
eulerFirstLaw = F_net_I - m*I_a_G_I;
[A, b] = equationsToMatrix(eulerFirstLaw==0, [F_x,F_y,F_z]);
constraints = simplify(A \ b);
F_x_sol = subs(constraints(1), {thdd, phidd, psidd}, ...
    {thddv_sol, phiddv_sol, psiddv_sol});
F_y_sol = subs(constraints(2), {thdd, phidd, psidd}, ...
    {thddv_sol, phiddv_sol, psiddv_sol});
F_z_sol = subs(constraints(3), {thdd, phidd, psidd}, ...
    {thddv_sol, phiddv_sol, psiddv_sol});

%% Numerical integration

% Constants
m1 = 2.5; %kg
R1 = 0.2; %m
l1 = 0.6; %m
g1 = 9.81; %m/s^2
eom = subs(eom, [m, R, l, g], [m1, R1, l1, g1]);

% Initial Conditions
th0 = 0; %rad
thd0 = 1.5; %rad/s
phi0 = 0.6; %rad
phid0 = -1; %rad/s
psi0 = 0; % rad
psid0 = 50; % rad/s
tspan = [0 30];
z0 = [th0; thd0; phi0; phid0; psi0; psid0];
eom = matlabFunction(eom, 'Vars', [thv,thdv,phiv,phidv,psiv,psidv]);

function dz = spherical_gyropendulum_eom(~,z,eom)
      th1 = z(1);
      thd1 = z(2);
      phi1 = z(3);
      phid1 = z(4);
      psi1 = z(5);
      psid1 = z(6);
      
      % evaluate second derivatives
      dd = eom(th1, thd1, phi1, phid1, psi1, psid1);
      thdd1 = dd(1);
      phidd1 = dd(2);
      psidd1 = dd(3);
      dz = [thd1; thdd1; phid1; phidd1; psid1; psidd1];
end

[t, z] = ode45(@(t, z) spherical_gyropendulum_eom(t,z,eom), tspan, z0, ...
    odeset('RelTol',1e-9,'AbsTol',1e-12));
th_sol = z(:,1);
thd_sol = z(:,2);
phi_sol = z(:,3);
phid_sol = z(:,4);
psi_sol = z(:,5);
psid_sol = z(:,6);

%% Plot coordinate results

figure('Name','Spherical Gyropendulum Solution');
sgtitle('Spherical Gyropendulum Solution');
subplot(3, 2, 1);
plot(t, th_sol);
xlabel('t (s)');
ylabel('\theta (rad)');
subplot(3, 2, 2);
plot(t, thd_sol);
xlabel('t (s)');
ylabel('d\theta/dt (rad/s)');
subplot(3, 2, 3);
plot(t, phi_sol);
xlabel('t (s)');
ylabel('\phi (rad)');
subplot(3, 2, 4);
plot(t, phid_sol);
xlabel('t (s)');
ylabel('d\phi/dt (rad/s)');
subplot(3, 2, 5);
plot(t, psi_sol);
xlabel('t (s)');
ylabel('\psi (rad)');
subplot(3, 2, 6);
plot(t, psid_sol);
xlabel('t (s)');
ylabel('d\psi/dt (rad/s)');

%% Plot reaction forces

% Evaluate reaction forces
F_x_fun = subs(sub_symfun_to_var(F_x_sol, c, cv), {m, R, l, g}, {m1, R1, l1, g1});
F_x_fun = matlabFunction(F_x_fun, "Vars", {thv, phiv, thdv, phidv, psidv});
F_x_val = F_x_fun(th_sol, phi_sol, thd_sol, phid_sol, psid_sol);
F_y_fun = subs(sub_symfun_to_var(F_y_sol, c, cv), {m, R, l, g}, {m1, R1, l1, g1});
F_y_fun = matlabFunction(F_y_fun, "Vars", {thv, phiv, thdv, phidv, psidv});
F_y_val = F_y_fun(th_sol, phi_sol, thd_sol, phid_sol, psid_sol);
F_z_fun = subs(sub_symfun_to_var(F_z_sol, c, cv), {m, R, l, g}, {m1, R1, l1, g1});
F_z_fun = matlabFunction(F_z_fun, "Vars", {thv, phiv, thdv, phidv, psidv});
F_z_val = F_z_fun(th_sol, phi_sol, thd_sol, phid_sol, psid_sol);

figure('Name','Joint Reaction Forces');
sgtitle('Spherical Gyropendulum Joint Reaction Forces');
subplot(3, 1, 1);
plot(t, F_x_val);
xlabel('t (s)');
ylabel('F_x (N)');
subplot(3, 1, 2);
plot(t, F_y_val);
xlabel('t (s)');
ylabel('F_y (N)');
subplot(3, 1, 3);
plot(t, F_z_val);
xlabel('t (s)');
ylabel('F_z (N)');

%% MATLAB Animation
fps = 60;         % Target animation frame rate
trail_len = 80;  % Number of past points to show in trail

% Interpolate solution to a uniform time spacing
t_a = (t(1):1/60:t(end))';
th_a   = interp1(t, th_sol, t_a, 'spline');
phi_a   = interp1(t, phi_sol, t_a, 'spline');
psi_a   = interp1(t, psi_sol, t_a, 'spline');

% Convert to (x, y, z) coordinates
x_a = l1 * sin(phi_a) .* cos(th_a);
y_a = l1 * sin(phi_a) .* sin(th_a);
z_a = l1 * cos(phi_a);

% Initialize figure
figure('Name','Spherical Gyropendulum Animation');
sgtitle('Spherical Gyropendulum Animation')
xlabel('X'); ylabel('Y'); zlabel('Z');
grid on; view(3); hold on;
plot3(0, 0, 0, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8);  % pivot
plot3([0 0], [0 0], 1.1*[-l1 l1], 'k:', 'LineWidth', 1);        % vertical
axis(1.1*[-l1 l1 -l1 l1 -l1 l1]);
arm = plot3([0 x_a(1)], [0 y_a(1)], [0 z_a(1)], 'b-', 'LineWidth', 2.5);
pt_G = plot3(x_a(1), y_a(1), z_a(1), 'ko', 'MarkerFaceColor', [0.2 0.2 0.2], 'MarkerSize', 7);
trail = plot3(x_a(1), y_a(1), z_a(1), 'r-', 'LineWidth', 1.2);
time_disp  = title(sprintf('t = %.2f s', t_a(1)));
set(time_disp, 'Position', [0, 0, 0.2*l1]);

% Create disk template
ang = linspace(0, 2*pi, 40);
disc_temp = [R1 * cos(ang); R1 * sin(ang); zeros(1, numel(ang))];
spoke_temp = [0 R1; 0 0; 0 0];
disc = patch(nan, nan, nan, [0.1 0.6 0.8], 'FaceAlpha', 0.55, 'EdgeColor', 'k');
spoke = plot3([0 R1], [0 0], [0 0], 'y-', 'LineWidth', 2.5);

for k = 1:length(t_a)
    % Transform rotor disc & spoke to hub position
    th1 = th_a(k);
    phi1 = phi_a(k);
    psi1 = psi_a(k);
    rot_a = double(subs(rot_B_to_I, {th,phi,psi}, {th1,phi1,psi1}));
    disc1  = rot_a * disc_temp  + [x_a(k); y_a(k); z_a(k)];
    spoke1 = rot_a * spoke_temp + [x_a(k); y_a(k); z_a(k)];
    % Update coordinates for graphics handles
    set(arm,   'XData', [0 x_a(k)], 'YData', [0 y_a(k)], 'ZData', [0 z_a(k)]);
    set(pt_G,  'XData', x_a(k), 'YData', y_a(k), 'ZData', z_a(k));
    set(disc,  'XData', disc1(1,:), 'YData', disc1(2,:), 'ZData', disc1(3,:));
    set(spoke, 'XData', spoke1(1,:), 'YData', spoke1(2,:), 'ZData', spoke1(3,:));
    idx0 = max(1, k - trail_len);
    set(trail, 'XData', x_a(idx0:k), 'YData', y_a(idx0:k), 'ZData', z_a(idx0:k));
    set(time_disp, 'String', sprintf('t = %.2f s', t_a(k)));
    drawnow limitrate;
    pause(.5/fps);
end

%% Simulink

% Additional variables for Simulink
stopTime = t(end);
N = length(th_sol);
scale = 20;
var_namesC = {'th', 'thd', 'phi', 'phid', 'psi', 'psid'};

% Build a struct of timeseries objects for a Simulink bus
simBusC = struct();
for k = 1:numel(var_namesC)
    simBusC.(var_namesC{k}) = timeseries(z(:, k), t, 'Name', var_namesC{k});
end

busInfoC = Simulink.Bus.createObject(simBusC);
simBusTypeC = evalin('base', busInfoC.busName);
clear(busInfoC.busName);

var_namesF = {'F_x', 'F_y', 'F_z'};
simBusF = struct();
simBusF.(var_namesF{1}) = timeseries(F_x_val, t, 'Name', var_namesF{1});
simBusF.(var_namesF{2}) = timeseries(F_y_val, t, 'Name', var_namesF{2});
simBusF.(var_namesF{3}) = timeseries(F_z_val, t, 'Name', var_namesF{3});

busInfoF = Simulink.Bus.createObject(simBusF);
simBusTypeF = evalin('base', busInfoF.busName);
clear(busInfoF.busName);