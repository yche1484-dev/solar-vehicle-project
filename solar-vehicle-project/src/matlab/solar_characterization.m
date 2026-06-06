% %MATLAB worksheet
% written by: Yifan Chen
% date: 15th March 2026
LE = 125; %luminous efficacys
length = 165; %millimeters
width = 135;  %millimeters
A = length*width;   %Area of panel
angle = [0 15 30 45 60 75 90];
E = [11000 42000 52000 59400 64000 72000 78000];             %illuminance
P_Light = (E .* A)/LE;
RL = 1;              %resistance measured
Vl = [1.3 1.5 2.7 2.7 3.7 4.5 6.0];            %voltage across the meter for each angle
Pl = (Vl.^2) /RL;      %calculated power load
% Solar panel price from Sparkyville Marketplace: $12
Eff = 100 * (Pl./P_Light);
disp(P_Light);
disp(Pl);
disp(Eff);
plot(angle, Pl);
title('Power vs Illuminance');
xlabel('Solar Panel Angle (deg)');
ylabel('Load Power (W)');
legend('Load Power')