clc, clearvars, close all;
addpath('lablinear\');

data = readtable('../Hackathon Database.xlsx');

%% Visualize Time Series
X = table2array(data(:, 'General_Electric_ActivePower'));
X = X(~isnan(X));

figure;
plot(X);
xlabel('Time');
ylabel('General Electric Active Power [kW]');
title('Initial Time Series');

%% Remove Trend
X_diff = diff(X);
figure;
plot(X_diff);
xlabel('Time');
ylabel('General Electric Active Power [kW]');
title('First differences');

%% Remove weekly seasonality
measurements_per_day = 95;
period = measurements_per_day * 7;
seasonality = seasonalcomponents(X_diff, period);

figure;
X_stat = X_diff - seasonality;
plot(X_stat);
xlabel('Time');
ylabel('General Electric Active Power [kW]');
title('Stationary Time Series');
