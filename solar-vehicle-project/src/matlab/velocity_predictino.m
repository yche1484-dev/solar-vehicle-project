%  FSE 100 - Introduction to Engineering
%  Project Deliverable 6: Predictive Model
%  Authors  : Yifan Chen
%  Date     : April 1, 2026
clc;        
clear;     
close all;  
%  STEP 1 — ENTER YOUR MEASURED VALUES HERE
% We measure this with a lux meter on the track where the car will run.
illuminance = 20000;   
% Size: 13.5 cm x 16.5 cm = 0.135 m x 0.165 m = 0.022275 m^2
panel_area = 0.022275;  % [m^2]
% Panel efficiency
panel_efficiency = 0.787;  % [lx]
% Motor_efficiency
motor_efficiency = 0.61;    % %
% Weigh the entire vehicle (body + panel + motor + wheels) on a scale.
mass = 0.45;            % [kg] 
% friction_coefficient
friction_coefficient = 0.025;   % [--]  (rolling friction coefficient)
%  STEP 2 — CALCULATE THE POWER THE MOTOR DELIVERS
%Convert lux (brightness) into W/m^2 
irradiance = illuminance * 0.00146; % [W/m^2]
%  Watts of solar energy hit our panel
% If 1 square meter gets 'irradiance' Watts, then our panel (which is
% smaller than 1 square meter) gets a proportional amount.
P_solar = irradiance * panel_area;
% P_solar is the total light energy hitting the panel [Watts]
% Watts the panel turn into electricity
P_electrical = P_solar * panel_efficiency;%  [Watts]
% Watts actually move the wheels
% The motor is also not perfect, so we multiply by motor efficiency.
P_mechanical = P_electrical * motor_efficiency;% [Watts]
%  STEP 3 — CALCULATE THE FRICTION FORCE SLOWING THE CAR DOWN
% Friction force;Formula: Friction Force = friction_coefficient x mass x gravity
gravity = 9.8;     % [m/s^2]  Earth's gravitational acceleration (fixed value)
F_friction = friction_coefficient * mass * gravity; % [Newtons]
%  STEP 4 — CALCULATE THE PREDICTED SPEED
% At steady (constant) speed, the motor's power exactly balances friction.
% We use the formula:  Power = Force x Speed
% Rearranged:          Speed = Power / Force
v_meters_per_second = P_mechanical / F_friction;% [m/s]
% Convert to feet per second 
% (1 meter = 3.28084 feet)
v_feet_per_second = v_meters_per_second * 3.28084;
% FINAL PREDICTED SPEED in [ft/s]
%  STEP 5 — PRINT THE RESULTS TO THE SCREEN
fprintf('--- RESULTS ---\n');
fprintf('Solar power hitting the panel  : %.4f Watts\n',   P_solar);
fprintf('Electricity from the panel     : %.4f Watts\n',   P_electrical);
fprintf('Mechanical power to the wheels : %.4f Watts\n',   P_mechanical);
fprintf('Friction force on the vehicle  : %.4f Newtons\n', F_friction);
fprintf('--------------------------------\n');
fprintf('PREDICTED SPEED                : %.4f ft/s\n',    v_feet_per_second);
fprintf('--------------------------------\n');
%  STEP 6 — MAKE A GRAPH (Required by the assignment)
%
%  This graph shows two things:
%    - The RED dashed line = how much power our motor can deliver
%      (this stays the same no matter how fast the car goes)
%    - The BLACK dot = the exact speed where the car will travel
%      given that power level
%
%  The x-axis is speed (ft/s), the y-axis is power (Watts).
% Create a range of speeds to show on the graph
speed_range = linspace(0, v_feet_per_second * 2, 300);  % [ft/s]
% The available power stays constant at P_mechanical for all speeds
power_line = P_mechanical * ones(size(speed_range));    % flat horizontal line
%graph
figure;   % Opens a new graph window
hold on;  % Allows us to draw multiple things on the same graph
% Draw the horizontal power line in red
plot(speed_range, power_line, 'r--', 'LineWidth', 2, ...
     'DisplayName', sprintf('Power Available = %.4f W', P_mechanical));
% Draw a black dot at the predicted speed
plot(v_feet_per_second, P_mechanical, 'ko', ...
     'MarkerSize', 10, 'MarkerFaceColor', 'k', ...
     'DisplayName', sprintf('Predicted Speed = %.4f ft/s', v_feet_per_second));
% Label the axes and add a title
xlabel('Vehicle Speed (ft/s)', 'FontSize', 12);
ylabel('Power (Watts)',         'FontSize', 12);
title('Solar Power Available vs. Vehicle Speed', 'FontSize', 13);
legend('Location', 'best', 'FontSize', 11);