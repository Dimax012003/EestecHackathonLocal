clc, clearvars, close all;
addpath('lablinear\');

data = readtable('../Hackathon Database.xlsx');

%% Visualize Time Series
X = table2array(data(:, 'General_Electric_ActivePower'));
X_stat = diff(X);
X = X(~isnan(X));

figure;
plot(X);
xlabel('Time');
ylabel('General Electric Active Power [kW]');
title('Initial Time Series');

%% Remove Trend
trend_window = 5000;
trend = movmean(X, trend_window);

% figure;
% plot(trend);
% xlabel('Time');
% ylabel('General Electric Active Power [kW]');
% title('Trend');

X_detrend = X - trend;
% figure;
% plot(X_detrend);
% xlabel('Time');
% ylabel('General Electric Active Power [kW]');
% title('Time Series without Trend');

%% Remove weekly seasonality
measurements_per_day = 95;
period1 = measurements_per_day * 7 / 5;
seasonality1 = seasonalcomponents(X_detrend, period1);

% figure;
X_stat1 = X_detrend - seasonality1;
% plot(X_stat1);
% xlabel('Time');
% ylabel('General Electric Active Power [kW]');
% title('Time Series without weekly seasonality');

%% Remove daily seasonality

period2 = period1 * 5;
seasonality2 = seasonalcomponents(X_stat1, period2);

% figure;
X_stat2 = X_stat1 - seasonality2;
% plot(X_stat);
% xlabel('Time');
% ylabel('General Electric Active Power [kW]');
% title('Stationary Time Series');

%% Compute and plot autocorrelation
figure;
autocorr(X_stat, 'NumLags', 10); % Adjust NumLags to analyze longer correlations
xlabel('Lag');
ylabel('Autocorrelation');
title('Autocorrelation of General Electric Active Power');
grid on;

%% Compute and plot partial autocorrelation

figure;
parcorr(X_stat, 'NumLags', 10); % Adjust 'NumLags' based on your data
xlabel('Lag');
ylabel('Partial Autocorrelation');
title('Partial Autocorrelation of General Electric Active Power');
grid on;

