%% Yielding versus Not Yielding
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

%duration=5.0;
%%
Avg_acc=[]; d_lt=[]; d_mt=[]; dv_lt=[]; dv_mt=[]; v_t=[]; den_sub=[]; den_tar=[]; speed_sub=[]; speed_tar=[];
for i = 1:length(game_D1)
    %if game_D1(i,20)-game_D1(i,4)>=duration/2
        acc_dummy=mean(trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)>=game_D1(i,4) & trj_1(:,4)<=game_D1(i,20),13));
        d_ltd=(trj_1(trj_1(:,1)==game_D1(i,3) & trj_1(:,4)==game_D1(i,4),6)-trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),6));
        d_mtd=(trj_1(trj_1(:,1)==game_D1(i,1) & trj_1(:,4)==game_D1(i,4),6)-trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),6));
        dv_ltd=(trj_1(trj_1(:,1)==game_D1(i,3) & trj_1(:,4)==game_D1(i,4),12)-trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),12));
        dv_mtd=(trj_1(trj_1(:,1)==game_D1(i,1) & trj_1(:,4)==game_D1(i,4),12)-trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),12));
        v_td=trj_1(trj_1(:,1)==game_D1(i,2) & trj_1(:,4)==game_D1(i,4),12);
        subject=trj_1(trj_1(:,14)==game_D1(i,6) & trj_1(:,4)==game_D1(i,4),:);
        target=trj_1(trj_1(:,14)==game_D1(i,7) & trj_1(:,4)==game_D1(i,4),:);
        den_subd=length(subject)/0.64; den_tard=length(target)/0.64;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end    
end
for i = 1:length(game_D2)
    %if game_D2(i,20)-game_D2(i,4)>=duration/2
        acc_dummy=mean(trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)>=game_D2(i,4) & trj_2(:,4)<=game_D2(i,20),13));
        d_ltd=(trj_2(trj_2(:,1)==game_D2(i,3) & trj_2(:,4)==game_D2(i,4),6)-trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)==game_D2(i,4),6));
        d_mtd=(trj_2(trj_2(:,1)==game_D2(i,1) & trj_2(:,4)==game_D2(i,4),6)-trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)==game_D2(i,4),6));
        dv_ltd=(trj_2(trj_2(:,1)==game_D2(i,3) & trj_2(:,4)==game_D2(i,4),12)-trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)==game_D2(i,4),12));
        dv_mtd=(trj_2(trj_2(:,1)==game_D2(i,1) & trj_2(:,4)==game_D2(i,4),12)-trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)==game_D2(i,4),12));
        v_td=trj_2(trj_2(:,1)==game_D2(i,2) & trj_2(:,4)==game_D2(i,4),12);
        subject=trj_2(trj_2(:,14)==game_D2(i,6) & trj_2(:,4)==game_D2(i,4),:);
        target=trj_2(trj_2(:,14)==game_D2(i,7) & trj_2(:,4)==game_D2(i,4),:);
        den_subd=length(subject)/0.64; den_tard=length(target)/0.64;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end     
end
for i = 1:length(game_D3)
    %if game_D3(i,20)-game_D3(i,4)>=duration/2
        acc_dummy=mean(trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)>=game_D3(i,4) & trj_3(:,4)<=game_D3(i,20),13));
        d_ltd=(trj_3(trj_3(:,1)==game_D3(i,3) & trj_3(:,4)==game_D3(i,4),6)-trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)==game_D3(i,4),6));
        d_mtd=(trj_3(trj_3(:,1)==game_D3(i,1) & trj_3(:,4)==game_D3(i,4),6)-trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)==game_D3(i,4),6));
        dv_ltd=(trj_3(trj_3(:,1)==game_D3(i,3) & trj_3(:,4)==game_D3(i,4),12)-trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)==game_D3(i,4),12));
        dv_mtd=(trj_3(trj_3(:,1)==game_D3(i,1) & trj_3(:,4)==game_D3(i,4),12)-trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)==game_D3(i,4),12));
        v_td=trj_3(trj_3(:,1)==game_D3(i,2) & trj_3(:,4)==game_D3(i,4),12);
        subject=trj_3(trj_3(:,14)==game_D3(i,6) & trj_3(:,4)==game_D3(i,4),:);
        target=trj_3(trj_3(:,14)==game_D3(i,7) & trj_3(:,4)==game_D3(i,4),:);
        den_subd=length(subject)/0.64; den_tard=length(target)/0.64;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end     
end
for i = 1:length(game_D4)
    %if game_D4(i,20)-game_D4(i,4)>=duration/2
        acc_dummy=mean(trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)>=game_D4(i,4) & trj_4(:,4)<=game_D4(i,20),13));
        d_ltd=(trj_4(trj_4(:,1)==game_D4(i,3) & trj_4(:,4)==game_D4(i,4),6)-trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),6));
        d_mtd=(trj_4(trj_4(:,1)==game_D4(i,1) & trj_4(:,4)==game_D4(i,4),6)-trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),6));
        dv_ltd=(trj_4(trj_4(:,1)==game_D4(i,3) & trj_4(:,4)==game_D4(i,4),12)-trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),12));
        dv_mtd=(trj_4(trj_4(:,1)==game_D4(i,1) & trj_4(:,4)==game_D4(i,4),12)-trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),12));
        v_td=trj_4(trj_4(:,1)==game_D4(i,2) & trj_4(:,4)==game_D4(i,4),12);
        subject=trj_4(trj_4(:,14)==game_D4(i,6) & trj_4(:,4)==game_D4(i,4),:);
        target=trj_4(trj_4(:,14)==game_D4(i,7) & trj_4(:,4)==game_D4(i,4),:);
        den_subd=length(subject)/0.5; den_tard=length(target)/0.5;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end        
end
for i = 1:length(game_D5)
    %if game_D5(i,20)-game_D5(i,4)>=duration/2
        acc_dummy=mean(trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)>=game_D5(i,4) & trj_5(:,4)<=game_D5(i,20),13));
        d_ltd=(trj_5(trj_5(:,1)==game_D5(i,3) & trj_5(:,4)==game_D5(i,4),6)-trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)==game_D5(i,4),6));
        d_mtd=(trj_5(trj_5(:,1)==game_D5(i,1) & trj_5(:,4)==game_D5(i,4),6)-trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)==game_D5(i,4),6));
        dv_ltd=(trj_5(trj_5(:,1)==game_D5(i,3) & trj_5(:,4)==game_D5(i,4),12)-trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)==game_D5(i,4),12));
        dv_mtd=(trj_5(trj_5(:,1)==game_D5(i,1) & trj_5(:,4)==game_D5(i,4),12)-trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)==game_D5(i,4),12));
        v_td=trj_5(trj_5(:,1)==game_D5(i,2) & trj_5(:,4)==game_D5(i,4),12);
        subject=trj_5(trj_5(:,14)==game_D5(i,6) & trj_5(:,4)==game_D5(i,4),:);
        target=trj_5(trj_5(:,14)==game_D5(i,7) & trj_5(:,4)==game_D5(i,4),:);
        den_subd=length(subject)/0.5; den_tard=length(target)/0.5;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end    
end
for i = 1:length(game_D6)
    %if game_D6(i,20)-game_D6(i,4)>=duration/2
        acc_dummy=mean(trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)>=game_D6(i,4) & trj_6(:,4)<=game_D6(i,20),13));
        d_ltd=(trj_6(trj_6(:,1)==game_D6(i,3) & trj_6(:,4)==game_D6(i,4),6)-trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)==game_D6(i,4),6));
        d_mtd=(trj_6(trj_6(:,1)==game_D6(i,1) & trj_6(:,4)==game_D6(i,4),6)-trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)==game_D6(i,4),6));
        dv_ltd=(trj_6(trj_6(:,1)==game_D6(i,3) & trj_6(:,4)==game_D6(i,4),12)-trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)==game_D6(i,4),12));
        dv_mtd=(trj_6(trj_6(:,1)==game_D6(i,1) & trj_6(:,4)==game_D6(i,4),12)-trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)==game_D6(i,4),12));
        v_td=trj_6(trj_6(:,1)==game_D6(i,2) & trj_6(:,4)==game_D6(i,4),12);
        subject=trj_6(trj_6(:,14)==game_D6(i,6) & trj_6(:,4)==game_D6(i,4),:);
        target=trj_6(trj_6(:,14)==game_D6(i,7) & trj_6(:,4)==game_D6(i,4),:);
        den_subd=length(subject)/0.5; den_tard=length(target)/0.5;
        speed_subd=length(subject(:,12))/sum(1./subject(:,12)); 
        speed_tard=length(target(:,12))/sum(1./target(:,12));
        if ~isempty(d_ltd) && ~isempty(d_mtd)
            Avg_acc=[Avg_acc;acc_dummy];
            d_lt=[d_lt;d_ltd];
            d_mt=[d_mt;d_mtd];
            dv_lt=[dv_lt;dv_ltd];
            dv_mt=[dv_mt;dv_mtd]; 
            v_t=[v_t;v_td];
            den_sub=[den_sub;den_subd];den_tar=[den_tar;den_tard];
            speed_sub=[speed_sub;speed_subd];speed_tar=[speed_tar;speed_tard];
        end 
    %end    
end
outcome=[Avg_acc,d_lt,d_mt,dv_lt,dv_mt,v_t,den_sub,den_tar,speed_sub,speed_tar];