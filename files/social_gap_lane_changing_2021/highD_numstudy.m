%% highD study on number of lane changes (100 meters (0.1 km) and 300 seconds (5 mins))
clear all; close all; clc;
D='E:/data';
S=dir(fullfile(D,'*_tracks.csv'));
B=dir(fullfile(D,'*_tracksMeta.csv'));
C={};
for i=11:31
% for i=32:57
    F=fullfile(D,S(i).name); W=fullfile(D,B(i).name);
    T=readtable(F); G=readtable(W);
    G.class = categorical(G.class); 
    G.class = renamecats(G.class,{'Car','Truck'},{'0','1'});
    G.class = str2double(string(G.class));
%    if ismember(i,[1:3 15:24])
    if ismember(i,15:24)
        L=[table2array(G(:,1)),repmat(4,height(G),1)];
    else    
        L=[table2array(G(:,1)),repmat(6,height(G),1)];
    end    
    Class_d=table2array(G(:,[1 7])); NoLC_d=table2array(G(:,[1 16]));
    P=table2array(T); 
    Class=distrib(P,Class_d); NoLC=distrib(P,NoLC_d); NoLane=distrib(P,L);
    P(:,26)=Class; P(:,27)=NoLC; P(:,28)=NoLane;
    C=[C,P];
end 
%% Data Extraction 
data=[];
for a=1:size(C,2)
    trj=C{1,a};
    for b=1:length(trj)
        trj(b,4)=trj(b,4)+trj(b,6)/2;       % Lateral Position: Upper left corner to the center of vehicle
        trj(b,1)=trj(b,1)*0.04-0.04;        % Frame convert to seconds
        if (trj(b,25)>4 && trj(b,28)==4) || (trj(b,25)>5 && trj(b,28)==6)
            trj(b,3)=trj(b,3)+trj(b,5);     % Longitudinal Position: Head to rear of vehicle
        end    
    end
    data_n=inform(trj); data=[data;data_n];
end  
save data_highDnumLC1.mat data
% save data_highDnumLC2.mat data
%% Combine two parts of datasets
load('data_highDnumLC1.mat')
data_D1=data;
load('data_highDnumLC2.mat')
data_D2=data;
data_D=[data_D1;data_D2];
save data_highDnumLC.mat data_D  
%% FD plot
clear all; close all; clc;
load data_highDnumLC.mat data_D  
data_D4=data_D(data_D(:,2)==4,:); data_D6=data_D(data_D(:,2)==6,:);

df=data_D6;
X=df(:,5); Y=df(:,4);
figure
scatter(X,Y)
xlabel('Density (veh/km/lane)')
ylabel('Flow (veh/h/lane)')
xlim([0 30])
ylim([0 2000])
set(findall(gcf,'-property','FontSize'),'FontSize',20);
%% Distribute 
function vc=distrib(t_data,add_data)
    vc=[];
    for a=1:length(add_data)
        id=find(t_data(:,2)==add_data(a,1));
        vc=[vc;repmat(add_data(a,2),length(id),1)];
    end    
end
%% Function to obtain information 
function output=inform(trj)
    output=[]; dt=300; dx=100;
    if trj(1,28)==4
        trj_upper=trj(trj(:,25)<4,:); trj_lower=trj(trj(:,25)>4,:);
        M=2;
    elseif trj(1,28)==6
        trj_upper=trj(trj(:,25)<5,:); trj_lower=trj(trj(:,25)>5,:);
        M=3;
    end 
    Time_end=max(trj(:,1)); Time_n=floor(Time_end/dt)*dt; Pos_n=400;

    for x=0:dx:(Pos_n-dx)
        for t=0:dt:(Time_n-dt)
            tt=0; td=0;
            trj_dummy=trj_upper(trj_upper(:,1)>=t & trj_upper(:,1)<=t+dt & trj_upper(:,3)>=x & trj_upper(:,3)<=x+dx,:);
            [~,idx]=unique(trj_dummy(:,2),'row','stable'); trj_uni=trj_dummy(idx,:);
            Num_LC=sum(trj_uni(:,27)); Truck_prop=sum(trj_uni(:,26))/size(trj_uni,1);
            Seg=[0;find(diff(trj_dummy(:,2)))]; 
            for i=1:length(Seg)-1
                if trj_dummy(Seg(i)+1,2)==trj_dummy(Seg(i+1),2)
                    time_d=trj_dummy(Seg(i+1),1)-trj_dummy(Seg(i)+1,1); tt=tt+time_d;
                    dist_d=trj_dummy(Seg(i)+1,3)-trj_dummy(Seg(i+1),3); td=td+dist_d;
                end    
            end
            Density=tt/(300*0.1)/M; Flow=0.12*td/M; Avg_speed=Flow/Density;            
            if ~isempty(trj_dummy)
                output=[output;Num_LC,trj_uni(1,28),Truck_prop,Flow,Density,Avg_speed];
            end    
        end
    end
    
    for x=0:dx:(Pos_n-dx)
        for t=0:dt:(Time_n-dt)
            tt=0; td=0;
            trj_dummy=trj_lower(trj_lower(:,1)>=t & trj_lower(:,1)<=t+dt & trj_lower(:,3)>=x & trj_lower(:,3)<=x+dx,:);
            [~,idx]=unique(trj_dummy(:,2),'row','stable'); trj_uni=trj_dummy(idx,:);
            Num_LC=sum(trj_uni(:,27)); Truck_prop=sum(trj_uni(:,26))/size(trj_uni,1);
            Seg=[0;find(diff(trj_dummy(:,2)))]; 
            for i=1:length(Seg)-1
                if trj_dummy(Seg(i)+1,2)==trj_dummy(Seg(i+1),2)
                    time_d=trj_dummy(Seg(i+1),1)-trj_dummy(Seg(i)+1,1); tt=tt+time_d;
                    dist_d=trj_dummy(Seg(i+1),3)-trj_dummy(Seg(i)+1,3); td=td+dist_d;
                end    
            end
            Density=tt/(300*0.1)/M; Flow=0.12*td/M; Avg_speed=Flow/Density;
            if ~isempty(trj_dummy)
                output=[output;Num_LC,trj_uni(1,28),Truck_prop,Flow,Density,Avg_speed];
            end    
        end
    end 
end
