clc, clearvars, close all;

%% Load data
data = readtable('../Hackathon Database.xlsx');

% Get column names
colNames = data.Properties.VariableNames;
disp(colNames);

normal_general_active_power = table2array(data(:, 'x01NormalGeneral_Electric_ActivePower'));

%% Visualize total active power
active_power = table2array(data(:, endsWith(colNames, 'ActivePower') & ...
    ~strcmp(colNames, 'General_Electric_ActivePower') & ...
    ~strcmp(colNames, 'x01NormalGeneral_Electric_ActivePower')));

total_active_power = sum(active_power, 2);

figure;
hold on;
plot(total_active_power);
% plot(normal_general_active_power);
hold off;
xlabel('Time');
ylabel('Active Power [kW]');
legend({'Total Active Power', 'Normal General Active Power'});
