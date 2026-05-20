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
load trj_1.mat trj_1
load trj_2.mat trj_2
load trj_3.mat trj_3
load trj_4.mat trj_4
load trj_5.mat trj_5
load trj_6.mat trj_6

df_US101_11=MFD(trj_1,1); df_US101_21=MFD(trj_2,1); df_US101_31=MFD(trj_3,1); % Column 1: density; 2:flow
df_US101_12=MFD(trj_1,2); df_US101_22=MFD(trj_2,2); df_US101_32=MFD(trj_3,2);
df_US101_13=MFD(trj_1,3); df_US101_23=MFD(trj_2,3); df_US101_33=MFD(trj_3,3);
df_US101_14=MFD(trj_1,4); df_US101_24=MFD(trj_2,4); df_US101_34=MFD(trj_3,4);
df_US101_15=MFD(trj_1,5); df_US101_25=MFD(trj_2,5); df_US101_35=MFD(trj_3,5);

df_I80_11=MFD(trj_4,1); df_I80_21=MFD(trj_5,1); df_I80_31=MFD(trj_6,1);       % I-80 HOV lane 
df_I80_12=MFD(trj_4,2); df_I80_22=MFD(trj_5,2); df_I80_32=MFD(trj_6,2);
df_I80_13=MFD(trj_4,3); df_I80_23=MFD(trj_5,3); df_I80_33=MFD(trj_6,3);
df_I80_14=MFD(trj_4,4); df_I80_24=MFD(trj_5,4); df_I80_34=MFD(trj_6,4);
df_I80_15=MFD(trj_4,5); df_I80_25=MFD(trj_5,5); df_I80_35=MFD(trj_6,5);

df_US101_L1=[df_US101_11;df_US101_21;df_US101_31]; df_US101_L2=[df_US101_12;df_US101_22;df_US101_32];
df_US101_L3=[df_US101_13;df_US101_23;df_US101_33]; df_US101_L4=[df_US101_14;df_US101_24;df_US101_34];
df_US101_L5=[df_US101_15;df_US101_25;df_US101_35]; 
df_US101=[df_US101_L1;df_US101_L2;df_US101_L3;df_US101_L4;df_US101_L5];
df_US101=df_US101(df_US101(:,2)<2400,:);
df_I80_L1=[df_I80_11;df_I80_21;df_I80_31]; df_I80_L2=[df_I80_12;df_I80_22;df_I80_32];
df_I80_L3=[df_I80_13;df_I80_23;df_I80_33]; df_I80_L4=[df_I80_14;df_I80_24;df_I80_34];
df_I80_L5=[df_I80_15;df_I80_25;df_I80_35];
df_I80=[df_I80_L1;df_I80_L2;df_I80_L3;df_I80_L4;df_I80_L5];
df_I80=df_I80(df_I80(:,2)<2400,:);
%% Find the critical point
df=df_US101;
options = optimoptions('fmincon','Display','off',...
    'Algorithm','sqp');
initial=[0,20,30];
lb=[0,15,20]; ub=[Inf,25,40];
problem = createOptimProblem('fmincon',...
    'objective',@(beta)Piecewise(beta,df),'x0',initial,...
    'lb',lb,'ub',ub,'options',options); 
gs = GlobalSearch('Display','iter');
parameter=run(gs,problem);
%% Flow versus density fitting plot
df=df_I80;
X=df(:,1); Y=df(:,2);
figure
scatter(X,Y)
xlabel('Density (veh/km/lane)')
ylabel('Flow (veh/h/lane)')
xlim([0 150])
ylim([0 3000])
set(findall(gcf,'-property','FontSize'),'FontSize',20);
%% Function to calculate lane density and flow
function PQ = MFD(Trj,Lane)
    P=[]; Q=[];
    D=150; T=300; % Space and Time aggregation intervals
    Trj_lanespec=Trj(Trj(:,14)==Lane,:);
    Time_start=min(Trj(:,4)); Time_end=max(Trj(:,4));
    Time_seq=Time_start:T:floor((Time_end-Time_start)/T)*T;
    Dist_start=min(Trj(:,6)); Dist_end=max(Trj(:,6));
    Dist_seq=Dist_start:D:floor((Dist_end-Dist_start)/D)*D;

    for t = 1:length(Time_seq)
        for d = 1:length(Dist_seq)-1
            dummy_lanespec=Trj_lanespec(Trj_lanespec(:,4)==Time_seq(t) ...
                & Trj_lanespec(:,6)>=Dist_seq(d) & Trj_lanespec(:,6)<=Dist_seq(d+1),:);
            n=size(dummy_lanespec,1);
            if n>2 && all(dummy_lanespec(:,12)) 
                p=1/mean(dummy_lanespec(:,17))*1000;  q=3600/mean(dummy_lanespec(:,18));
                P=[P;p]; Q=[Q;q];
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
