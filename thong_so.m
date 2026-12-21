%% THONG SO (mm, kg, rad). Goc theo quy uoc bao cao:
% q2 do tu phuong ngang, q3, q4 tuong doi; phi = q2+q3+q4, phi = -90 do: giac chui xuong.
clear; clc; close all;

P.d1 = 103;  P.a2 = 115;  P.a3 = 120;  P.a4 = 115;     % H, L1, L2, L4 (do)
Papp = P;  Papp.a4 = 114.5;                            % L4 trong app, dung cho diem da day
phi_tool = -pi/2;

% Gioi han khop q1..q4 (chua chot theo chan cung that)
lim = deg2rad([-180 180; 0 120; -135 0; -150 -30]);

% Firmware (config.h): toc do, gia toc khop J1..J4
omega_max = [120 60 80 90];          % do/s
alpha_max = [720 120 160 150];       % do/s^2

% Khoi luong don ve dau xa moi cum: {kg, khau, khoang cach tu dau khau (mm)}
M = { 0.089,'l1',P.a2;               % P3 tai J3
      0.046,'l2',P.a3;               % P4 tai J4
      0.036,'tool',45;               % P5: co tay + servo J5
      0.009,'tool',P.a4;             % dau hut
      0.050,'payload',P.a4 };        % vat

% Mo-men ket (kg.cm) tai 4,8 V va 6 V: J2 TD8120MG, J3 MG996R, J4 MG90S; noi suy o U
U   = 5.8;
Mst = [interp1([4.8 6],[15 20],U) interp1([4.8 6],[9.4 11],U) interp1([4.8 6],[1.8 2.2],U)];
k_lv  = 0.4;                         % tieu chi: mo-men lam viec <= 40% mo-men ket
g = 9.81;  kappa = 1.1;  dt = 0.005; % kappa: +10% quan tinh rieng cac khau

% Diem da day (settings.json, vat tru): [goc de (do), r, z]
day.pick  = [-51.0 183.64 55.38];
day.place = [ 15.3 186.33 85.50];
