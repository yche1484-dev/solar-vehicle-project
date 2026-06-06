%% Gears Lab Activity – MATLAB Script
% Author: Yifan Chen
% Date: 3/23/2026
% This script computes:
% 1) Minimum torque required to move the vehicle (predictive model)
% 2) Motor torque–speed characteristic curve
clc; clear; close all;
% Part 1: Constants
mu_r = 0.6;              % coefficient of friction (unitless)
g = 9.81;                % gravity (m/s^2)
td = 2;                  % number of wheels on drive axle
nt = 4;                  % total number of wheels
r_tire = 0.03;           % tire radius (m) <-- update based on your design
% Part 1: Mass Vector
m = [0.436 0.416 0.422];     % masses (kg)
% Part 1: Calculations 
% Normal force per wheel
N = (m * g) / nt;        % (N)
% Friction force
Ff = mu_r * td .* N;     % (N)
% Minimum torque required
Tmin = Ff .* r_tire;     % (Nm)
% Part 1: Plot Torque vs Mass 
figure;
plot(m, Tmin, 'o-', 'LineWidth', 2);
xlabel('Mass (kg)');
ylabel('Minimum Torque (Nm)');
title('Minimum Required Torque vs Mass');
grid on;