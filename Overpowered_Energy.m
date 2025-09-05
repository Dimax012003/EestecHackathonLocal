data=readtable('Hackathon Database.xlsx');
t=1:672;
machine=data{t,3:15};


sums=[];
for j=1:672
    means=mean(machine(j,:));
    sum=0;
    for i=1:13
        if (machine(j,i)>means)
            sum=sum+machine(j,i)-means;
        end
    end
    sums=[sums sum];
end

figure();
plot(t,sums);
title('1η βδομαδα');
grid on;


t1=673:2*672;
machine1=data{t1,3:15};

sums=[];
for j=1:672
    means=mean(machine(j,:));
    sum=0;
    for i=1:13
        if (machine1(j,i)>means)
            sum=sum+machine1(j,i)-means;
        end
    end
    sums=[sums sum];
end

figure();
plot(t,sums);
title('2η βδομαδα');
grid on;
