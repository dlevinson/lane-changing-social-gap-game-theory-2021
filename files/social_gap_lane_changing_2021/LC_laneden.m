%% Target and Subject Lane density when changing lanes
clear all; close all; clc;
load data_D1.mat data_D1; load data_D2.mat data_D2; load data_D3.mat data_D3;
load data_D4.mat data_D4; load data_D5.mat data_D5; load data_D6.mat data_D6;
load trj_1.mat trj_1; load trj_2.mat trj_2; load trj_3.mat trj_3;
load trj_4.mat trj_4; load trj_5.mat trj_5; load trj_6.mat trj_6;
[~,d1]=unique(data_D1(:,1)); [~,d2]=unique(data_D2(:,1)); [~,d3]=unique(data_D3(:,1));
[~,d4]=unique(data_D4(:,1)); [~,d5]=unique(data_D5(:,1)); [~,d6]=unique(data_D6(:,1));
data_D1=data_D1(d1,:); data_D2=data_D2(d2,:); data_D3=data_D3(d3,:);
data_D4=data_D4(d4,:); data_D5=data_D5(d5,:); data_D6=data_D6(d6,:);
[den_sub1,den_tar1]=loop(trj_1,data_D1); [den_sub2,den_tar2]=loop(trj_2,data_D2);
[den_sub3,den_tar3]=loop(trj_3,data_D3); [den_sub4,den_tar4]=loop(trj_4,data_D4);
[den_sub5,den_tar5]=loop(trj_5,data_D5); [den_sub6,den_tar6]=loop(trj_6,data_D6);

den_sub=[den_sub1;den_sub2;den_sub3;den_sub4;den_sub5;den_sub6];
den_tar=[den_tar1;den_tar2;den_tar3;den_tar4;den_tar5;den_tar6];
den_com=[den_sub,den_tar];

%% Loop function
function [den_sub,den_tar] = loop(trj,data_D)
    den_sub=[];den_tar=[];
    for i=1:size(data_D)
        den_sd=den(trj,data_D(i,23),data_D(i,18),data_D(i,25));
        den_td=den(trj,data_D(i,24),data_D(i,18),data_D(i,25));
        if den_sd~=0 && den_td~=0
            den_sub=[den_sub;den_sd];
            den_tar=[den_tar;den_td];
        end    
    end    
end    
%% Density calculation
function density = den(trj,lane,t,X)
    r=100;
    trj_r=trj(trj(:,4)==t & trj(:,14)==lane & trj(:,6)>=X-r & trj(:,6)<=X+r,:);
%     trj_dummy=trj(trj(:,4)==t & trj(:,14)==lane,:);
%     trj_r=trj_dummy(trj_dummy(:,6)-X>0,:);
    if size(trj_r,1)>3
        density=1/mean(trj_r(:,17))*1000;
    else
        density=0;
    end
end