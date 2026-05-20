%% Data import
clear all; close all; clc;
trj_1=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0750am-0805am.csv'));
trj_2=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0805am-0820am.csv'));
trj_3=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0820am-0835am.csv'));
trj_4=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0400-0415.csv'));
trj_5=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0500-0515.csv'));
trj_6=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0515-0530.csv'));
%% Data processing
tw=2.5/0.1; % Time Window Horizon
% Delete motorbikes
trj_1=trj_1(trj_1(:,11)~=1,:);
trj_2=trj_2(trj_2(:,11)~=1,:);
trj_3=trj_3(trj_3(:,11)~=1,:);
trj_4=trj_4(trj_4(:,11)~=1,:);
trj_5=trj_5(trj_5(:,11)~=1,:);
trj_6=trj_6(trj_6(:,11)~=1,:);
% Delete data of ramp lanes & HOV lanes
trj_1=trj_1((trj_1(:,14)~=7) & (trj_1(:,14)~=8),:);
trj_2=trj_2((trj_2(:,14)~=7) & (trj_2(:,14)~=8),:);
trj_3=trj_3((trj_3(:,14)~=7) & (trj_3(:,14)~=8),:);
trj_4=trj_4((trj_4(:,14)~=7) & (trj_4(:,14)~=1),:);
trj_5=trj_5((trj_5(:,14)~=7) & (trj_5(:,14)~=1),:);
trj_6=trj_6((trj_6(:,14)~=7) & (trj_6(:,14)~=1),:);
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
%% US-101 trajectories-0750am-0805am
% Extract DLC and MLC
DLC_data1=[];MLC_data1=[];
LC_endtime1=find(diff(trj_1(:,14))~=0 & diff(trj_1(:,1))==0);
for i=1:length(LC_endtime1)
    if  trj_1((find(trj_1(:,1)==trj_1(LC_endtime1(i),1),1,'first')),14)==6 ...
            || trj_1(LC_endtime1(i)+1,14)==6
        dummyM=trj_1((find(trj_1(:,1)==trj_1(LC_endtime1(i),1),1,'first')):LC_endtime1(i),:);   
        MLC_data1=[MLC_data1;dummyM];   
    else
        if (find(trj_1(:,1)==trj_1(LC_endtime1(i),1),1,'first')) < (LC_endtime1(i)-tw)
            dummyD=trj_1((LC_endtime1(i)-tw):LC_endtime1(i),:);
        else
            dummyD=trj_1((find(trj_1(:,1)==trj_1(LC_endtime1(i),1),1,'first')):LC_endtime1(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data1=[DLC_data1;dummyD];
        %end    
    end    
end    
DLC_data1=unique(DLC_data1,'rows'); MLC_data1=unique(MLC_data1,'rows');

%% US-101 trajectories-0805am-0820am
% Extract DLC and MLC
DLC_data2=[];MLC_data2=[];
LC_endtime2=find(diff(trj_2(:,14))~=0 & diff(trj_2(:,1))==0);
for i=1:length(LC_endtime2)
    if  trj_2((find(trj_2(:,1)==trj_2(LC_endtime2(i),1),1,'first')),14)==6 ...
            || trj_2(LC_endtime2(i)+1,14)==6
        dummyM=trj_2((find(trj_2(:,1)==trj_2(LC_endtime2(i),1),1,'first')):LC_endtime2(i),:);
        MLC_data2=[MLC_data2;dummyM];  
    else
        if (find(trj_2(:,1)==trj_2(LC_endtime2(i),1),1,'first')) < (LC_endtime2(i)-tw)
            dummyD=trj_2((LC_endtime2(i)-tw):LC_endtime2(i),:);
        else
            dummyD=trj_2((find(trj_2(:,1)==trj_2(LC_endtime2(i),1),1,'first')):LC_endtime2(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data2=[DLC_data2;dummyD]; 
        %end    
    end    
end    
DLC_data2=unique(DLC_data2,'rows'); MLC_data2=unique(MLC_data2,'rows');
%% US-101 trajectories-0820am-0835am
% Extract DLC and MLC
DLC_data3=[];MLC_data3=[];
LC_endtime3=find(diff(trj_3(:,14))~=0 & diff(trj_3(:,1))==0);
for i=1:length(LC_endtime3)
    if  trj_3((find(trj_3(:,1)==trj_3(LC_endtime3(i),1),1,'first')),14)==6 ...
            || trj_3(LC_endtime3(i)+1,14)==6
        dummyM=trj_3((find(trj_3(:,1)==trj_3(LC_endtime3(i),1),1,'first')):LC_endtime3(i),:);
        MLC_data3=[MLC_data3;dummyM];   
    else
        if (find(trj_3(:,1)==trj_3(LC_endtime3(i),1),1,'first')) < (LC_endtime3(i)-tw)
            dummyD=trj_3((LC_endtime3(i)-tw):LC_endtime3(i),:);
        else
            dummyD=trj_3((find(trj_3(:,1)==trj_3(LC_endtime3(i),1),1,'first')):LC_endtime3(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data3=[DLC_data3;dummyD]; 
        %end    
    end    
end    
DLC_data3=unique(DLC_data3,'rows'); MLC_data3=unique(MLC_data3,'rows');

%% I-80 trajectories-0400-0415
% Extract DLC and MLC
DLC_data4=[];MLC_data4=[];
LC_endtime4=find(diff(trj_4(:,14))~=0 & diff(trj_4(:,1))==0);
for i=1:length(LC_endtime4)
    if  trj_4((find(trj_4(:,1)==trj_4(LC_endtime4(i),1),1,'first')),14)==6 ...
            || trj_4(LC_endtime4(i)+1,14)==6
        dummyM=trj_4((find(trj_4(:,1)==trj_4(LC_endtime4(i),1),1,'first')):LC_endtime4(i),:);
        MLC_data4=[MLC_data4;dummyM];  
    else
        if (find(trj_4(:,1)==trj_4(LC_endtime4(i),1),1,'first')) < (LC_endtime4(i)-tw)
            dummyD=trj_4((LC_endtime4(i)-tw):LC_endtime4(i),:);
        else
            dummyD=trj_4((find(trj_4(:,1)==trj_4(LC_endtime4(i),1),1,'first')):LC_endtime4(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data4=[DLC_data4;dummyD]; 
        %end    
    end    
end    
DLC_data4=unique(DLC_data4,'rows'); MLC_data4=unique(MLC_data4,'rows');

%% I-80 trajectories-0415-0430
% Extract DLC and MLC
DLC_data5=[];MLC_data5=[];
LC_endtime5=find(diff(trj_5(:,14))~=0 & diff(trj_5(:,1))==0);
for i=1:length(LC_endtime5)
    if  trj_5((find(trj_5(:,1)==trj_5(LC_endtime5(i),1),1,'first')),14)==6 ...
            || trj_5(LC_endtime5(i)+1,14)==6
        dummyM=trj_5((find(trj_5(:,1)==trj_5(LC_endtime5(i),1),1,'first')):LC_endtime5(i),:);
        MLC_data5=[MLC_data5;dummyM];   
    else
        if (find(trj_5(:,1)==trj_5(LC_endtime5(i),1),1,'first')) < (LC_endtime5(i)-tw)
            dummyD=trj_5((LC_endtime5(i)-tw):LC_endtime5(i),:);
        else
            dummyD=trj_5((find(trj_5(:,1)==trj_5(LC_endtime5(i),1),1,'first')):LC_endtime5(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data5=[DLC_data5;dummyD];
        %end    
    end    
end    
DLC_data5=unique(DLC_data5,'rows'); MLC_data5=unique(MLC_data5,'rows');

%% I-80 trajectories-0430-0445
% Extract DLC and MLC
DLC_data6=[];MLC_data6=[];
LC_endtime6=find(diff(trj_6(:,14))~=0 & diff(trj_6(:,1))==0);
for i=1:length(LC_endtime6)
    if  trj_6((find(trj_6(:,1)==trj_6(LC_endtime6(i),1),1,'first')),14)==6 ...
            || trj_6(LC_endtime6(i)+1,14)==6
        dummyM=trj_6((find(trj_6(:,1)==trj_6(LC_endtime6(i),1),1,'first')):LC_endtime6(i),:);
        MLC_data6=[MLC_data6;dummyM];  
    else
        if (find(trj_6(:,1)==trj_6(LC_endtime6(i),1),1,'first')) < (LC_endtime6(i)-tw)
            dummyD=trj_6((LC_endtime6(i)-tw):LC_endtime6(i),:);
        else
            dummyD=trj_6((find(trj_6(:,1)==trj_6(LC_endtime6(i),1),1,'first')):LC_endtime6(i),:);
        end
        %if abs(mean(dummyD(:,13)))>=0.1
            DLC_data6=[DLC_data6;dummyD];
        %end    
    end    
end    
DLC_data6=unique(DLC_data6,'rows'); MLC_data6=unique(MLC_data6,'rows');
%% Define game and its player information
% Segment of lane changes
Seg_D1=[0;find(diff(DLC_data1(:,1))~=0 | (diff(DLC_data1(:,1))==0 & diff(DLC_data1(:,14))~=0))];
Seg_M1=[0;find(diff(MLC_data1(:,1))~=0 | (diff(MLC_data1(:,1))==0 & diff(MLC_data1(:,14))~=0))];
Seg_D2=[0;find(diff(DLC_data2(:,1))~=0 | (diff(DLC_data2(:,1))==0 & diff(DLC_data2(:,14))~=0))]; 
Seg_M2=[0;find(diff(MLC_data2(:,1))~=0 | (diff(MLC_data2(:,1))==0 & diff(MLC_data2(:,14))~=0))]; 
Seg_D3=[0;find(diff(DLC_data3(:,1))~=0 | (diff(DLC_data3(:,1))==0 & diff(DLC_data3(:,14))~=0))]; 
Seg_M3=[0;find(diff(MLC_data3(:,1))~=0 | (diff(MLC_data3(:,1))==0 & diff(MLC_data3(:,14))~=0))]; 
Seg_D4=[0;find(diff(DLC_data4(:,1))~=0 | (diff(DLC_data4(:,1))==0 & diff(DLC_data4(:,14))~=0))]; 
Seg_M4=[0;find(diff(MLC_data4(:,1))~=0 | (diff(MLC_data4(:,1))==0 & diff(MLC_data4(:,14))~=0))]; 
Seg_D5=[0;find(diff(DLC_data5(:,1))~=0 | (diff(DLC_data5(:,1))==0 & diff(DLC_data5(:,14))~=0))]; 
Seg_M5=[0;find(diff(MLC_data5(:,1))~=0 | (diff(MLC_data5(:,1))==0 & diff(MLC_data5(:,14))~=0))]; 
Seg_D6=[0;find(diff(DLC_data6(:,1))~=0 | (diff(DLC_data6(:,1))==0 & diff(DLC_data6(:,14))~=0))]; 
Seg_M6=[0;find(diff(MLC_data6(:,1))~=0 | (diff(MLC_data6(:,1))==0 & diff(MLC_data6(:,14))~=0))]; 

game_D1=g(Seg_D1,DLC_data1,trj_1); %game_M1=g(Seg_M1,MLC_data1,trj_1); 
game_D2=g(Seg_D2,DLC_data2,trj_2); %game_M2=g(Seg_M2,MLC_data2,trj_2);
game_D3=g(Seg_D3,DLC_data3,trj_3); %game_M3=g(Seg_M3,MLC_data3,trj_3); 
game_D4=g(Seg_D4,DLC_data4,trj_4); %game_M4=g(Seg_M4,MLC_data4,trj_4);
game_D5=g(Seg_D5,DLC_data5,trj_5); %game_M5=g(Seg_M5,MLC_data5,trj_5); 
game_D6=g(Seg_D6,DLC_data6,trj_6); %game_M6=g(Seg_M6,MLC_data6,trj_6);

game_N1=NC(trj_1,1); game_N2=NC(trj_2,1); 
game_N3=NC(trj_3,1); game_N4=NC(trj_4,2); 
game_N5=NC(trj_5,2); game_N6=NC(trj_6,2);

% [~,ia1] = unique(game_N1(:,1:3),'rows'); game_N1 = game_N1(ia1,:);
% [~,ia2] = unique(game_N2(:,1:3),'rows'); game_N2 = game_N2(ia2,:);
% [~,ia3] = unique(game_N3(:,1:3),'rows'); game_N3 = game_N3(ia3,:);
% [~,ia4] = unique(game_N4(:,1:3),'rows'); game_N4 = game_N4(ia4,:);
% [~,ia5] = unique(game_N5(:,1:3),'rows'); game_N5 = game_N5(ia5,:);
% [~,ia6] = unique(game_N6(:,1:3),'rows'); game_N6 = game_N6(ia6,:);
% 
% game_N4=game_N4(1:round(0.6*length(game_N4)),:); 
% game_N5=game_N5(1:round(0.6*length(game_N5)),:);
% game_N6=game_N6(1:round(0.6*length(game_N6)),:);

save game_D1.mat game_D1 
save game_D2.mat game_D2
save game_D3.mat game_D3
save game_D4.mat game_D4
save game_D5.mat game_D5
save game_D6.mat game_D6

save game_N1.mat game_N1
save game_N2.mat game_N2
save game_N3.mat game_N3
save game_N4.mat game_N4
save game_N5.mat game_N5
save game_N6.mat game_N6
%%
load game_N1.mat game_N1
load game_N2.mat game_N2
load game_N3.mat game_N3
load game_N4.mat game_N4
load game_N5.mat game_N5
load game_N6.mat game_N6

YNY1=lag(game_D1,trj_1);YNY2=lag(game_D2,trj_2);YNY3=lag(game_D3,trj_3);
YNY4=lag(game_D4,trj_4);YNY5=lag(game_D5,trj_5);YNY6=lag(game_D6,trj_6);
YNYY1=lag(game_N1,trj_1);YNYY2=lag(game_N2,trj_2);YNYY3=lag(game_N3,trj_3);
YNYY4=lag(game_N4,trj_4);YNYY5=lag(game_N5,trj_5);YNYY6=lag(game_N6,trj_6);

% save game_M1.mat game_M1
% save game_M2.mat game_M2
% save game_M3.mat game_M3
% save game_M4.mat game_M4
% save game_M5.mat game_M5
% save game_M6.mat game_M6

save YNY1.mat YNY1
save YNY2.mat YNY2
save YNY3.mat YNY3
save YNY4.mat YNY4
save YNY5.mat YNY5
save YNY6.mat YNY6

save YNYY1.mat YNYY1
save YNYY2.mat YNYY2
save YNYY3.mat YNYY3
save YNYY4.mat YNYY4
save YNYY5.mat YNYY5
save YNYY6.mat YNYY6
%% Find non-changing cases
function [game] = NC(Trj,whichdata)
    ID=unique(Trj(:,1));
    game=[];
    tw=5/0.1; % Time Window Horizon
    if whichdata==1
        Lane_location=[2.1,5.6,9.1,12.6,16.1,19.6];
        Lane_width=3.5;
    elseif whichdata==2
        Lane_location=[1.45,5.25,9.05,12.85,16.65,20.45];
        Lane_width=3.8;
    end 
    for z=1:length(ID)
        Trj_dummy=Trj(Trj(:,1)==ID(z),:);
        segment=[0;find(diff(Trj_dummy(:,14))~=0);length(Trj_dummy)];
        for y=1:length(segment)-1
            clip=Trj_dummy(segment(y)+1:segment(y+1),:);
            sect=floor(length(clip)/tw);
            if sect~=0
                for s=1:sect
                    m_id=clip(end-s*tw+1,1);
                    t_id=clip(end-(s-1)*tw,16);
                    lead_id=clip(end-(s-1)*tw,15);
                    lane_id=clip(end-s*tw+1,14);
                    if lane_id==1
                        Lane_Pos=Lane_location(1);
                    elseif lane_id==2
                        Lane_Pos=Lane_location(2);
                    elseif lane_id==3
                        Lane_Pos=Lane_location(3);
                    elseif lane_id==4
                        Lane_Pos=Lane_location(4);
                    elseif lane_id==5
                        Lane_Pos=Lane_location(5);
                    elseif lane_id==6
                        Lane_Pos=Lane_location(6);
                    end 
                    
                    if clip(end-s*tw+1,16)==clip(end-(s-1)*tw,16) & lead_id~=0 & t_id~=0 &...
                        (max(clip(:,5))-Lane_Pos>=(Lane_width/2) |...
                        Lane_Pos-min(clip(:,5))>=(Lane_width/2)) &...
                        find(Trj(:,1)==t_id,1) & find(Trj(:,1)==lead_id,1)
                    
                        subject_lane=clip(end-s*tw+1,14);
                        target_lane=0;
                        start_time=clip(end-s*tw+1,4);
                        end_time=clip(end-(s-1)*tw,4);
                        
                        lag_info=Trj((Trj(:,4)<=end_time) & (Trj(:,4)>=start_time) & (Trj(:,1)==t_id) ,:);
                        if ~isempty(lag_info) & length(lag_info)<=tw
                            new_start_lag=lag_info(1,4);
                        elseif ~isempty(find(diff(lag_info(:,14)),1,'last'))
                            new_start_lag=lag_info(find(diff(lag_info(:,14)),1,'last'),4);
                        else
                            new_start_lag=start_time;
                        end 
                        start_time=max([start_time,new_start_lag]);
                        Lane_id=Trj((Trj(:,1)==m_id) & (Trj(:,4)>=start_time)& (Trj(:,4)<=(4*end_time-3*start_time)),14);
                        if ~isempty(lag_info) & sum(abs(diff(Lane_id)))==0                    
                            m_v=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),12);
                            t_v=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),12);
                            l_v=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),12);
                            d_mt=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6)-...
                                Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),6);
                            d_ml=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),6)-...
                                Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6);
                            d_ml_i=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==end_time),6)-...
                                Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),6);
                            m_v_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),12);
                            t_v_i=Trj((Trj(:,1)==t_id)&(Trj(:,4)==end_time),12);
                            d_mt_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),6)-...
                                Trj((Trj(:,1)==t_id)&(Trj(:,4)==end_time),6);
                            acc_m=mean(Trj((Trj(:,1)==m_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                            acc_t=mean(Trj((Trj(:,1)==t_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                            acc_lead=mean(Trj((Trj(:,1)==lead_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                            mid_time=(end_time+start_time)/2;
                            length_m=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),9);
                            length_lead=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),9);
                            if ~isempty(t_v_i) & ~isempty(d_ml_i) & ~isempty(d_ml) & m_v~=0 & t_v~=0
                                game_dummy=[m_id,t_id,lead_id,start_time,end_time,subject_lane,...
                                    target_lane,m_v,t_v,l_v,d_mt,d_ml,d_ml_i,m_v_i,t_v_i,d_mt_i,acc_m,acc_t,acc_lead,mid_time,length_m,length_lead];
                                game=[game;game_dummy];
                            end    
                        end
                    end    
                end     
            end    
        end    
    end
    game=game(game(:,10)>0,:);
end

%% Find lane-changing cases
function [game] = g(Seg,LC,Trj)
    game=[];
    for i =1:length(Seg)-1
        m_id=LC(Seg(i)+1,1);
        next_frame=LC(Seg(i+1),2)+1;
        t_id=Trj((Trj(:,1)==m_id) & (Trj(:,2)==next_frame),16);
        lead_id=Trj((Trj(:,1)==m_id) & (Trj(:,2)==next_frame),15);
        if t_id ~=0 & lead_id~=0 & find(Trj(:,1)==t_id,1) & find(Trj(:,1)==lead_id,1)
            subject_lane=Trj((Trj(:,1)==m_id) & (Trj(:,2)==LC(Seg(i+1),2)),14);
            target_lane=Trj((Trj(:,1)==m_id) & (Trj(:,2)==next_frame),14);
            start_time=LC(Seg(i)+1,4);
            end_time=LC(Seg(i+1),4);

            lag_info=Trj((Trj(:,4)<=end_time) & (Trj(:,1)==t_id),:); 
            if ~isempty(lag_info) & length(lag_info)<=(end_time-start_time)*10
                new_start_lag=lag_info(1,4);
            elseif ~isempty(find(diff(lag_info(:,14)),1,'last'))
                new_start_lag=lag_info(find(diff(lag_info(:,14)),1,'last'),4);
            else
                new_start_lag=start_time;
            end 
            start_time=max([start_time,new_start_lag]);
            
            Lane_id=Trj((Trj(:,1)==m_id) & (Trj(:,4)>=start_time)& (Trj(:,4)<=(2*end_time-start_time)),14);                       
            if ~isempty(lag_info) & (end_time-start_time)>=2.0 & sum(abs(diff(Lane_id)))==1
                
                m_v=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),12);
                t_v=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),12);
                l_v=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),12);
                d_mt=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6)-...
                    Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),6);
                d_ml=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),6)-...
                    Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6);
                d_ml_i=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==end_time),6)-...
                    Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),6);
                m_v_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),12);
                t_v_i=Trj((Trj(:,1)==t_id)&(Trj(:,4)==end_time),12);
                d_mt_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==end_time),6)-...
                    Trj((Trj(:,1)==t_id)&(Trj(:,4)==end_time),6);
                acc_m=mean(Trj((Trj(:,1)==m_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                acc_t=mean(Trj((Trj(:,1)==t_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                acc_lead=mean(Trj((Trj(:,1)==lead_id)&(Trj(:,4)>=start_time)&(Trj(:,4)<=end_time),13));
                if ~isempty(d_ml) & m_v~=0 & t_v~=0
                    game_dummy=[m_id,t_id,lead_id,start_time,end_time,subject_lane,...
                        target_lane,m_v,t_v,l_v,d_mt,d_ml,d_ml_i,m_v_i,t_v_i,d_mt_i,acc_m,acc_t,acc_lead];
                    game=[game;game_dummy];
                end    
            end    
        end
    end
    game=game(game(:,10)>0,:); 
end
%% Find yielding and not yielding behaviors (not yielding=1,yielding=0)
function [lag_behavior]=lag(game,Trj)
    lag_behavior=[];
    for k=1:length(game)
       lag_acc=mean(Trj(Trj(:,1)==game(k,2) & Trj(:,4)>=game(k,4) & Trj(:,4)<=game(k,20),13));
        if lag_acc>0.05*9.8
            b_dummy=1;
        elseif lag_acc<-0.05*9.8
            b_dummy=2;
        else    
            b_dummy=3;   
        end
        lag_behavior=[lag_behavior;b_dummy];
    end    

end
