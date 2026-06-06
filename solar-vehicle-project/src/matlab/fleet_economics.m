% Name: Engineering Economics 
% Author: Yifan Chen
% Date: 3/30/2026
% Description:
%   This script computes:
%   - Yearly loan payment
%   - Yearly earnings
%   - Yearly cost (loan + OMR)
%   - Net profit
%   - Yearly ROI
%   - Lifetime ROI (5 years)
clc; clear;
% Given Data
Cost = 50e6;        % Initial cost (loan amount) in dollars
OMR = 0.5e6;        % Yearly Operation/Maintenance/Repair cost
i = 0.03;           % Annual interest rate
Life = 5;           % Loan duration in years
Fares = 1.75;       % Dollars per mile
MilesPerDay = 800;  % Miles per vehicle per day
Cars = 30;          % Number of cars
DaysPerYear = 365;  % Operating days per year
% Yearly Income
YearlyIncome = Cars * MilesPerDay * DaysPerYear * Fares;
% Yearly Loan Payment (Capital Recovery Formula)
% R = P * (i / (1 - (1+i)^(-n)))
LoanR = Cost * (i / (1 - (1 + i)^(-Life)));
% Yearly Cost
YearlyCost = LoanR + OMR;
% Net Profit
NetProfit = YearlyIncome - YearlyCost;
% ROI Calculations
ROI_Yearly = NetProfit / Cost * 100;          % in %
ROI_Lifetime = (NetProfit * Life) / Cost * 100; % in %
% Display Results
disp(LoanR)
disp(YearlyIncome)
disp(YearlyCost)
disp(NetProfit)
disp(ROI_Yearly)
disp(ROI_Lifetime)