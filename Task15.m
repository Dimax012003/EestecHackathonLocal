data=readtable('Hackathon Database.xlsx');
t=1:35041;
y=data{1:35041,"General_Electric_ActivePower"};
figure();
plot(t,y);
grid on;
week1=672;
week4=2688;

t=1:2688;

keys=36:49;

X_power=data{1:week4,keys};
X_power_test=data{week4+1:week4+week1,keys};

y=data{1:week4,"General_Electric_ActivePower"};
y_test=data{week4+1:week4+week1,"General_Electric_ActivePower"};

mdl=stepwiselm(X_power,y);
y_pred=predict(mdl,X_power);

y_pred2=predict(mdl,X_power_test);
figure();
plot(1:672,y_pred2,1:672,y_test);
grid on;


[B,fitInfo]=lasso(X_power,y,'Lambda',0.1);
y_pred_1=X_power*B+fitInfo.Intercept;

y_pred_2=X_power_test*B+fitInfo.Intercept;
figure();
plot(1:672,y_pred_2,1:672,y_test);
grid on;