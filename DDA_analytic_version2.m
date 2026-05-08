% Physical constants
kB = 1.381e-23;     % J/K
T  = 308.15;        % K
mu = 0.03;          % Pa s

% Diffusion coefficients (m^2/s)
D_itr = 6.010e-10; %D
D_amp = 9.54e-10;
D_cas = 3.002e-10;

%D_itr = 1.15e-11; %D'
%D_amp = 1.05e-11;
%D_cas = 9.62e-12;

% Convert to m^2/hr
D_itr = D_itr * 3600;
D_amp = D_amp * 3600;
D_cas = D_cas * 3600;

%% -------- Experimental disk parameters --------

% Disk radius (meters)
%RAD_disk = 3e-3;  % 3 mm for all disks

% thickness
%height_disk = 1e-3; % 1 mm or less

%volume (V =pi(r^2)h)
%volume_disk = 28.27; %ul
%volume_disk_ml = 0.0283; %ml

%% -------- Agar thickness --------
h_agar = 8.66; % mm

% Total drug mass in disk (µg)
M_itr = 50;    % Itraconazole
M_amp = 20;    % Amphotericin B
M_cas = 5;     % Caspofungin

%M_itr = 1.415;    % Itraconazole
%M_amp = 0.566;    % Amphotericin B
%M_cas = 0.1415;     % Caspofungin
%% -------- Spatial domain --------
Rmax = 20e-3;        % 20 mm in meters
Nr   = 400;
r    = linspace(0, Rmax, Nr)';

% Timexz
t_eval = 48;        % hours

%% -------- Analytical diffusion solution --------
C_itr = (M_itr ./ (4*pi*D_itr*t_eval)) .* ...
        exp(-r.^2 ./ (4*D_itr*t_eval));

C_amp = (M_amp ./ (4*pi*D_amp*t_eval)) .* ...
        exp(-r.^2 ./ (4*D_amp*t_eval));

C_cas = (M_cas ./ (4*pi*D_cas*t_eval)) .* ...
        exp(-r.^2 ./ (4*D_cas*t_eval));

%ug/mm^2
C_itr = C_itr * 1e-6;
C_amp = C_amp * 1e-6;
C_cas = C_cas * 1e-6;

C_itr = C_itr / h_agar;
C_amp = C_amp / h_agar;
C_cas = C_cas / h_agar;

% convert mm^3 → mL (1 mL = 1000 mm^3)
C_itr = C_itr * 1000;
C_amp = C_amp * 1000;
C_cas = C_cas * 1000;

% Convert radius to mm for plotting
r_mm = r * 1e3;

%% -------- Plot --------
figure;
plot(r_mm, C_itr, 'Color', [0 0.6 0], 'LineWidth', 2); hold on;   % green
plot(r_mm, C_amp, 'Color', [0 0 1], 'LineWidth', 2);             % blue
plot(r_mm, C_cas, 'Color', [0.85 0 0], 'LineWidth', 2);          % red

xlabel('Radius (mm)', 'FontSize', 18, 'FontWeight', 'bold');
ylabel('Concentration (\mug/mL)', 'FontSize', 18, 'FontWeight', 'bold');
xlim([0 20]);
legend('Itraconazole','AMB','Caspofungin');
set(gca,'FontSize',16,'FontWeight','bold');
