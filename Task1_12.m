clc; close all; clear;
data    = readtable('Hackathon Database.xlsx');  % Read data

%% Task 1: Total Load Check (real vs. normal + diff)
t       = 1:2688;  % Define range
normal  = data{1:2688,2}';  % Extract normal values
real    = sum(data{1:2688, 3:15}, 2)';  % Compute real values using sum from columns 3 to 15

% Replace spikes (values > 600) with neighboring values
for i = 1:length(real)
    if real(i) > 600
        if i > 1
            real(i) = real(i-1);  % Replace with previous value
        else
            real(i) = real(i+1);  % Edge case (first element) -> use next value
        end
    end
end

% Replace spikes (values > 600) with neighboring values
for i = 1:length(normal)
    if normal(i) > 600
        if i > 1
            normal(i) = normal(i-1);  % Replace with previous value
        else
            normal(i) = normal(i+1);  % Edge case (first element) -> use next value
        end
    end
end

% Compute difference and clip values > 40
X = min(real - normal, 40);

real = min(real, 600);
normal = min(normal, 600);

% Plot the difference
figure();
subplot(2, 1, 2);
plot(t, X, 'r', 'LineWidth', 1.5);
hold on;  % Keep the current plot
yline(0, 'k--', 'LineWidth', 1);  % Add black dashed line at y=0
hold off;
grid on;
xlabel('Time');
ylabel('Difference');
title('Difference between Real and Normal');
legend('Clipped Difference', 'Zero line');  % Update legend

% Plot real vs normal
subplot(2, 1, 1);
plot(t, real, 'b', 'LineWidth', 1.5); 
hold on;
plot(t, normal, 'g', 'LineWidth', 1.5); 
hold off;
grid on;
xlabel('Time');
ylabel('Load');
title('Real vs Normal Load');
legend('Real', 'Normal');

%% Convert to stationary time series

figure;
X_stat = diff(X)';
plot(X_stat);
xlabel('Time');
ylabel('General Electric Active Power [kW]');
title('First differences');

%% Plot autocorrelation

autocorr(X_stat, 'NumLags', 10); % Adjust NumLags to analyze longer correlations
xlabel('Lag');
ylabel('Autocorrelation');
title('Autocorrelation of Fisrt Differences');
grid on;

%% Plot partial autocorrelation

figure;
parcorr(X_stat, 'NumLags', 10); % Adjust 'NumLags' based on your data
xlabel('Lag');
ylabel('Partial Autocorrelation');
title('Partial Autocorrelation of General Electric Active Power');
grid on;

%% Make predictions
p = 6;
q = 0;
model = armax(X_stat, [p, q]);

numSteps = 7; % Predict next 7 values
Y_pred = predict(model, X_stat, numSteps); % Forecast 7 steps ahead

% Plot results
figure;
hold on;
plot(X_stat, 'b', 'DisplayName', 'Original Data');
plot(Y_pred, 'r', 'DisplayName', '7-Step Forecast');
xlabel('Time');
ylabel('General Electric Active Power');
title('7-Step Ahead Forecast using ARMAX');
legend;
grid on;
hold off;


