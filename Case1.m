data=readtable('Hackathon Database.xlsx');
t=1:672;
data{t,"x04Ironing_Electric_ActiveEnergy"}=0.8*data{t,"x04Ironing_Electric_ActiveEnergy"};
normal=data{t,"x01NormalGeneral_Electric_ActiveEnergy"};
machine=data{t,[3:4,6:15]};

for i=1:672
    accecible_energy=normal(i)-sum(data{i,3:15});
    machine(i,:)=data{i,[3:4,6:15]};
    if(data{i,2}>sum(list))
        mean1=mean(machine(i,:));
        machine(i,:)=mean1*ones(1,12);
        machine(i,:)=machine(i,:).*data{i,[21:22,24:33]};
        machine(i,:)=machine(i,:)+(accecible_energy/12).*ones(1,12);
    else
        mean1=mean(machine(i,:));
        machine(i,:)=mean1*ones(1,12);
    end
end

figure();
for i=1:12
    plot(t,machine(:,i));
    hold on;
end
grid on;

figure();
plot(t,data{t,"x04Ironing_Electric_ActiveEnergy"});
title('Ironing Electric');
grid on;