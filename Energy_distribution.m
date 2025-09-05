data=readtable('Hackathon Database.xlsx');
t=1:672;
machine=data{t,3:15};


for i=1:672
    list=machine(i,:);
    if(data{i,2}>sum(list))
        mean1=mean(machine(i,:));
        machine(i,:)=mean1*ones(1,13);
        machine(i,:)=machine(i,:).*data{i,21:33};
    else
        mean1=mean(machine(i,:));
        machine(i,:)=mean1*ones(1,13);
    end
end

figure();
plot(t,machine(:,2),t,data{t,3});
title('Κατανομή ενέργειας');
legend('Normalized','Initial');
grid on;