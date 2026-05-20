%% Data import
clear all; close all; clc;
trj_1=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0750am-0805am.csv'));
trj_2=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0805am-0820am.csv'));
trj_3=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0820am-0835am.csv'));
trj_4=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0400-0415.csv'));
trj_5=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0500-0515.csv'));
trj_6=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0515-0530.csv'));
%% Data processing
% Delete data of ramp lanes
trj_1=trj_1((trj_1(:,14)~=7) & (trj_1(:,14)~=8),:);
trj_2=trj_2((trj_2(:,14)~=7) & (trj_2(:,14)~=8),:);
trj_3=trj_3((trj_3(:,14)~=7) & (trj_3(:,14)~=8),:);
trj_4=trj_4((trj_4(:,14)~=7),:);
trj_5=trj_5((trj_5(:,14)~=7),:);
trj_6=trj_6((trj_6(:,14)~=7),:);
% Unit convert
trj_1(:,4)=(trj_1(:,4)-min(trj_1(:,4)))/1000; % millisecond -> second
trj_2(:,4)=(trj_2(:,4)-min(trj_2(:,4)))/1000;
trj_3(:,4)=(trj_3(:,4)-min(trj_3(:,4)))/1000;
trj_4(:,4)=(trj_4(:,4)-min(trj_4(:,4)))/1000;
trj_5(:,4)=(trj_5(:,4)-min(trj_5(:,4)))/1000;
trj_6(:,4)=(trj_6(:,4)-min(trj_6(:,4)))/1000;
trj_1(:,5:10)=trj_1(:,5:10)*0.3048;           % feet -> meter
trj_2(:,5:10)=trj_2(:,5:10)*0.3048;
trj_3(:,5:10)=trj_3(:,5:10)*0.3048;
trj_4(:,5:10)=trj_4(:,5:10)*0.3048;
trj_5(:,5:10)=trj_5(:,5:10)*0.3048;
trj_6(:,5:10)=trj_6(:,5:10)*0.3048;
trj_1(:,17)=trj_1(:,17)*0.3048;               % feet -> meter
trj_2(:,17)=trj_2(:,17)*0.3048;
trj_3(:,17)=trj_3(:,17)*0.3048;
trj_4(:,17)=trj_4(:,17)*0.3048;
trj_5(:,17)=trj_5(:,17)*0.3048;
trj_6(:,17)=trj_6(:,17)*0.3048;
trj_1(:,12:13)=trj_1(:,12:13)*0.3048;         % feet/second -> m/s & feet/second^2 -> m/s^2
trj_2(:,12:13)=trj_2(:,12:13)*0.3048;
trj_3(:,12:13)=trj_3(:,12:13)*0.3048;
trj_4(:,12:13)=trj_4(:,12:13)*0.3048;
trj_5(:,12:13)=trj_5(:,12:13)*0.3048;
trj_6(:,12:13)=trj_6(:,12:13)*0.3048;

save trj_1.mat trj_1
save trj_2.mat trj_2
save trj_3.mat trj_3
save trj_4.mat trj_4
save trj_5.mat trj_5
save trj_6.mat trj_6  
%% MFD lane-wise calculation
clear all; close all; clc;
%%
load trj_1.mat trj_1
load trj_2.mat trj_2
load trj_3.mat trj_3
load trj_4.mat trj_4
load trj_5.mat trj_5
load trj_6.mat trj_6

df_US101_1=MFD(trj_1); df_US101_2=MFD(trj_2); df_US101_3=MFD(trj_3); % Column 1: density; 2:flow
df_I80_1=MFD(trj_4); df_I80_2=MFD(trj_5); df_I80_3=MFD(trj_6);       % Column 1: density; 2:flow

df_US101=[df_US101_1;df_US101_2;df_US101_3]; df_US101=df_US101(~isnan(df_US101(:,1)),:);
df_I80=[df_I80_1;df_I80_2;df_I80_3]; df_I80=df_I80(~isnan(df_I80(:,1)),:);
%% Find the critical point
df=df_US101;
options = optimoptions('fmincon','Display','off',...
    'Algorithm','sqp');
initial=[0,0,25];
lb=[0,20,20]; ub=[30,25,35];
problem = createOptimProblem('fmincon',...
    'objective',@(beta)Piecewise(beta,df),'x0',initial,...
    'lb',lb,'ub',ub,'options',options); 
gs = GlobalSearch('Display','iter');
parameter=run(gs,problem);
%% Flow versus density fitting plot
df=df_US101;
X=df(:,1); Y=df(:,2);
figure
scatter(X,Y)
xlabel('Density (veh/km/lane)')
ylabel('Flow (veh/h/lane)')
xlim([0 150])
ylim([0 3000])
set(findall(gcf,'-property','FontSize'),'FontSize',20);
%% Function to calculate lane density and flow
function PQ = MFD(Trj)
    P=[]; Q=[];
    D=150; T=300; % Space and Time aggregation intervals
    Time_start=min(Trj(:,4)); Time_end=max(Trj(:,4));
    Time_seq=Time_start:T:floor((Time_end-Time_start)/T)*T;
    Dist_start=min(Trj(:,6)); Dist_end=max(Trj(:,6));
    Dist_seq=Dist_start:D:floor((Dist_end-Dist_start)/D)*D;

    for t = 1:length(Time_seq)
        for d = 1:length(Dist_seq)-1
            dummy_P=[]; dummy_Q=[];
            dummy_trj=Trj(Trj(:,4)==Time_seq(t) ...
                & Trj(:,6)>=Dist_seq(d) & Trj(:,6)<=Dist_seq(d+1),:);
            if size(dummy_trj,1)>10
                for l=1:5
                    dummy_lanespec=dummy_trj(dummy_trj(:,14)==l,:);
                    if size(dummy_lanespec,1)>3 && all(dummy_lanespec(:,12)) 
                        p=1000/mean(dummy_lanespec(:,17));  q=3600/mean(dummy_lanespec(:,18));
                        dummy_P=[dummy_P;p]; dummy_Q=[dummy_Q;q];
                    end    
                end
                P=[P;mean(dummy_P)];Q=[Q;mean(dummy_Q)];
            end    
        end    
    end    
    PQ=[P,Q];
end
%% CP function
function error=Piecewise(beta,df)
    df_l=df(df(:,1)>beta(3),:);
    yy_pred=beta(1)*100-beta(2).*(df_l(:,1)-beta(3));
    yy_obs=df_l(:,2);  
    error=sum((yy_obs-yy_pred).^2);
end
