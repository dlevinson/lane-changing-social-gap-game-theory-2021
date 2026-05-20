%%
clear all; close all; clc;
load game_D1.mat game_D1
load game_D2.mat game_D2
load game_D3.mat game_D3
load game_D4.mat game_D4
load game_D5.mat game_D5
load game_D6.mat game_D6

load trj_1.mat trj_1
load trj_2.mat trj_2
load trj_3.mat trj_3
load trj_4.mat trj_4
load trj_5.mat trj_5
load trj_6.mat trj_6

%% Lane-changing acceleration process
Avgacc_US101=[]; Avgacc_I80=[]; Accspeed_US101=[]; Accspeed_I80=[];
for i = 1:length(game_D1)
    %if game_D1(i,5)-game_D1(i,4)>=duration
        acc_dummy=mean(trj_1(trj_1(:,1)==game_D1(i,1) & trj_1(:,4)>=game_D1(i,4) & trj_1(:,4)<=game_D1(i,20),13));
        start_dummy=trj_1(trj_1(:,1)==game_D1(i,1) & trj_1(:,4)==game_D1(i,4),12);
        end_dummy=trj_1(trj_1(:,1)==game_D1(i,1) & trj_1(:,4)==game_D1(i,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Accspeed_US101=[Accspeed_US101;end_dummy/start_dummy];
        end
    %end    
end
for j = 1:length(game_D2)
    %if game_D2(j,5)-game_D2(j,4)>=duration
        acc_dummy=mean(trj_2(trj_2(:,1)==game_D2(j,1) & trj_2(:,4)>=game_D2(j,4) & trj_2(:,4)<=game_D2(j,20),13));
        start_dummy=trj_2(trj_2(:,1)==game_D2(j,1) & trj_2(:,4)==game_D2(j,4),12);
        end_dummy=trj_2(trj_2(:,1)==game_D2(j,1) & trj_2(:,4)==game_D2(j,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Accspeed_US101=[Accspeed_US101;end_dummy/start_dummy];
        end
    %end    
end 
for k = 1:length(game_D3)
    %if game_D3(k,5)-game_D3(k,4)>=duration
        acc_dummy=mean(trj_3(trj_3(:,1)==game_D3(k,1) & trj_3(:,4)>=game_D3(k,4) & trj_3(:,4)<=game_D3(k,20),13));
        start_dummy=trj_3(trj_3(:,1)==game_D3(k,1) & trj_3(:,4)==game_D3(k,4),12);
        end_dummy=trj_3(trj_3(:,1)==game_D3(k,1) & trj_3(:,4)==game_D3(k,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Accspeed_US101=[Accspeed_US101;end_dummy/start_dummy];
        end
    %end    
end

for i = 1:length(game_D4)
    %if game_D4(i,5)-game_D4(i,4)>=duration
        acc_dummy=mean(trj_4(trj_4(:,1)==game_D4(i,1) & trj_4(:,4)>=game_D4(i,4) & trj_4(:,4)<=game_D4(i,20),13));
        start_dummy=trj_4(trj_4(:,1)==game_D4(i,1) & trj_4(:,4)==game_D4(i,4),12);
        end_dummy=trj_4(trj_4(:,1)==game_D4(i,1) & trj_4(:,4)==game_D4(i,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Accspeed_I80=[Accspeed_I80;end_dummy/start_dummy];
        end
    %end    
end
for j = 1:length(game_D5)
    %if game_D5(j,5)-game_D5(j,4)>=duration
        acc_dummy=mean(trj_5(trj_5(:,1)==game_D5(j,1) & trj_5(:,4)>=game_D5(j,4) & trj_5(:,4)<=game_D5(j,20),13));
        start_dummy=trj_5(trj_5(:,1)==game_D5(j,1) & trj_5(:,4)==game_D5(j,4),12);
        end_dummy=trj_5(trj_5(:,1)==game_D5(j,1) & trj_5(:,4)==game_D5(j,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Accspeed_I80=[Accspeed_I80;end_dummy/start_dummy];
        end
    %end    
end 
for k = 1:length(game_D6)
    %if game_D6(k,5)-game_D6(k,4)>=duration
        acc_dummy=mean(trj_6(trj_6(:,1)==game_D6(k,1) & trj_6(:,4)>=game_D6(k,4) & trj_6(:,4)<=game_D6(k,20),13));
        start_dummy=trj_6(trj_6(:,1)==game_D6(k,1) & trj_6(:,4)==game_D6(k,4),12);
        end_dummy=trj_6(trj_6(:,1)==game_D6(k,1) & trj_6(:,4)==game_D6(k,20),12);
        if start_dummy~=0 && ~isempty(end_dummy)
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Accspeed_I80=[Accspeed_I80;end_dummy/start_dummy];
        end
    %end    
end 
%% Yielding deceleration process
Avgdacc_US101=[]; Avgdacc_I80=[]; Avgacc_US101=[]; Avgacc_I80=[];
Daccspeed_US101=[]; Daccspeed_I80=[]; Baccspeed_US101=[]; Baccspeed_I80=[];
for i = 1:length(game_D1)
    %if game_D1(i,5)-game_D1(i,4)>=duration
        acc_info=trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)>=game_D1(i,4) & trj_1(:,4)<=game_D1(i,20),13);
        speed_info=trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)>=game_D1(i,4)& trj_1(:,4)<=game_D1(i,20),12);
        start_dummy=trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),12);
        end_dummy=trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_US101=[Avgdacc_US101;dacc_dummy];
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Daccspeed_US101=[Daccspeed_US101;min_dummy/start_dummy];
            Baccspeed_US101=[Baccspeed_US101;end_dummy/min_dummy];
        end
    %end    
end
for j = 1:length(game_D2)
    %if game_D2(j,5)-game_D2(j,4)>=duration
        acc_info=trj_2(trj_2(:,1)==game_D2(j,2) & trj_2(:,4)>=game_D2(j,4) & trj_2(:,4)<=game_D2(j,20),13);
        speed_info=trj_2(trj_2(:,1)==game_D2(j,2) & trj_2(:,4)>=game_D2(j,4) & trj_2(:,4)<=game_D2(j,20),12);
        start_dummy=trj_2(trj_2(:,1)==game_D2(j,2) & trj_2(:,4)==game_D2(j,4),12);
        end_dummy=trj_2(trj_2(:,1)==game_D2(j,2) & trj_2(:,4)==game_D2(j,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_US101=[Avgdacc_US101;dacc_dummy];
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Daccspeed_US101=[Daccspeed_US101;min_dummy/start_dummy];
            Baccspeed_US101=[Baccspeed_US101;end_dummy/min_dummy];
        end 
    %end    
end 
for k = 1:length(game_D3)
    %if game_D3(k,5)-game_D3(k,4)>=duration
        acc_info=trj_3(trj_3(:,1)==game_D3(k,2) & trj_3(:,4)>=game_D3(k,4) & trj_3(:,4)<=game_D3(k,20),13);
        speed_info=trj_3(trj_3(:,1)==game_D3(k,2) & trj_3(:,4)>=game_D3(k,4) & trj_3(:,4)<=game_D3(k,20),12);
        start_dummy=trj_3(trj_3(:,1)==game_D3(k,2) & trj_3(:,4)==game_D3(k,4),12);
        end_dummy=trj_3(trj_3(:,1)==game_D3(k,2) & trj_3(:,4)==game_D3(k,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_US101=[Avgdacc_US101;dacc_dummy];
            Avgacc_US101=[Avgacc_US101;acc_dummy];
            Daccspeed_US101=[Daccspeed_US101;min_dummy/start_dummy];
            Baccspeed_US101=[Baccspeed_US101;end_dummy/min_dummy];
        end    
    %end    
end

for i = 1:length(game_D4)
    %if game_D4(i,5)-game_D4(i,4)>=duration
        acc_info=trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)>=game_D4(i,4) & trj_4(:,4)<=game_D4(i,20),13);
        speed_info=trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)>=game_D4(i,4) & trj_4(:,4)<=game_D4(i,20),12);
        start_dummy=trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),12);
        end_dummy=trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_I80=[Avgdacc_I80;dacc_dummy];
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Daccspeed_I80=[Daccspeed_I80;min_dummy/start_dummy];
            Baccspeed_I80=[Baccspeed_I80;end_dummy/min_dummy];
        end
    %end    
end
for j = 1:length(game_D5)
    %if game_D5(j,5)-game_D5(j,4)>=duration
        acc_info=trj_5(trj_5(:,1)==game_D5(j,2) & trj_5(:,4)>=game_D5(j,4) & trj_5(:,4)<=game_D5(j,20),13);
        speed_info=trj_5(trj_5(:,1)==game_D5(j,2) & trj_5(:,4)>=game_D5(j,4) & trj_5(:,4)<=game_D5(j,20),12);
        start_dummy=trj_5(trj_5(:,1)==game_D5(j,2) & trj_5(:,4)==game_D5(j,4),12);
        end_dummy=trj_5(trj_5(:,1)==game_D5(j,2) & trj_5(:,4)==game_D5(j,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_I80=[Avgdacc_I80;dacc_dummy];
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Daccspeed_I80=[Daccspeed_I80;min_dummy/start_dummy];
            Baccspeed_I80=[Baccspeed_I80;end_dummy/min_dummy];
        end
    %end    
end 
for k = 1:length(game_D6)
    %if game_D6(k,5)-game_D6(k,4)>=duration
        acc_info=trj_6(trj_6(:,1)==game_D6(k,2) & trj_6(:,4)>=game_D6(k,4) & trj_6(:,4)<=game_D6(k,20),13);
        speed_info=trj_6(trj_6(:,1)==game_D6(k,2) & trj_6(:,4)>=game_D6(k,4) & trj_6(:,4)<=game_D6(k,20),12);
        start_dummy=trj_6(trj_6(:,1)==game_D6(k,2) & trj_6(:,4)==game_D6(k,4),12);
        end_dummy=trj_6(trj_6(:,1)==game_D6(k,2) & trj_6(:,4)==game_D6(k,20),12);
        min_id=find(speed_info==min(speed_info),1);
        min_dummy=speed_info(min_id);
        dacc_dummy=mean(acc_info(1:min_id));
        acc_dummy=mean(acc_info(min_id:end));
        if start_dummy~=0 & ~isempty(end_dummy)
            Avgdacc_I80=[Avgdacc_I80;dacc_dummy];
            Avgacc_I80=[Avgacc_I80;acc_dummy];
            Daccspeed_I80=[Daccspeed_I80;min_dummy/start_dummy];
            Baccspeed_I80=[Baccspeed_I80;end_dummy/min_dummy];
        end    
    %end    
end 
%% Extract local trajectory
% j=10;
% X_vm=trj_1(trj_1(:,1)==game_N1(j,1) & trj_1(:,4)>=game_N1(j,4) & trj_1(:,4)<=game_N1(j,5),5);
% %X_vt=trj_1(trj_1(:,1)==game_D1(j,2) & trj_1(:,4)>=game_D1(j,5)-duration & trj_1(:,4)<=game_D1(j,5),6);
% %X_vl=trj_1(trj_1(:,1)==game_D1(j,3) & trj_1(:,4)>=game_D1(j,5)-duration & trj_1(:,4)<=game_D1(j,5),6);
% %start_dummy=trj_1(trj_1(:,1)==game_D1(j,1) & trj_1(:,4)==game_D1(j,5)-duration,12);
% %end_dummy=trj_1(trj_1(:,1)==game_D1(j,1) & trj_1(:,4)==game_D1(j,5),12);
% %sb=end_dummy/start_dummy;
% lane_ID=trj_1(trj_1(:,1)==game_N1(j,1) & trj_1(:,4)>=game_N1(j,4) & trj_1(:,4)<=game_N1(j,5),14);
% nb=[X_vm,lane_ID];
