%% Data import
clear all; close all; clc;
trj_1=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0750am-0805am.csv'));
trj_2=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0805am-0820am.csv'));
trj_3=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\US-101\\trajectories-0820am-0835am.csv'));
trj_4=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0400-0415.csv'));
trj_5=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0500-0515.csv'));
trj_6=table2array(readtable('C:\\Users\\Adminis\\Desktop\\Data Extraction\\I-80\\trajectories-0515-0530.csv'));
%% Data processing
tw=5/0.1; % Time Window Horizon
% Delete motorbikes
trj_1=trj_1(trj_1(:,11)~=1,:);
trj_2=trj_2(trj_2(:,11)~=1,:);
trj_3=trj_3(trj_3(:,11)~=1,:);
trj_4=trj_4(trj_4(:,11)~=1,:);
trj_5=trj_5(trj_5(:,11)~=1,:);
trj_6=trj_6(trj_6(:,11)~=1,:);
% Delete data of ramp lanes
trj_1=trj_1((trj_1(:,14)~=7) & (trj_1(:,14)~=8),:);
trj_2=trj_2((trj_2(:,14)~=7) & (trj_2(:,14)~=8),:);
trj_3=trj_3((trj_3(:,14)~=7) & (trj_3(:,14)~=8),:);
trj_4=trj_4(trj_4(:,14)~=7,:);
trj_5=trj_5(trj_5(:,14)~=7,:);
trj_6=trj_6(trj_6(:,14)~=7,:);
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
% Extract DLC
DLC_data1=[];
LC_endtime1=find(diff(trj_1(:,14))~=0 & diff(trj_1(:,1))==0);
for i=1:length(LC_endtime1)
    if  trj_1(LC_endtime1(i)-tw/2,14)~=6 && trj_1(LC_endtime1(i)+tw/2,14)~=6
        dummyD=trj_1((LC_endtime1(i)-tw/2):LC_endtime1(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data1=[DLC_data1;dummyD];
        end    
    end    
end  
%% US-101 trajectories-0805am-0820am
% Extract DLC
DLC_data2=[];
LC_endtime2=find(diff(trj_2(:,14))~=0 & diff(trj_2(:,1))==0);
for i=1:length(LC_endtime2)
    if  trj_2(LC_endtime2(i)-tw/2,14)~=6 && trj_2(LC_endtime2(i)+tw/2,14)~=6
        dummyD=trj_2((LC_endtime2(i)-tw/2):LC_endtime2(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data2=[DLC_data2;dummyD];
        end    
    end    
end   
%% US-101 trajectories-0820am-0835am
% Extract DLC
DLC_data3=[];
LC_endtime3=find(diff(trj_3(:,14))~=0 & diff(trj_3(:,1))==0);
for i=1:length(LC_endtime3)
    if  trj_3(LC_endtime3(i)-tw/2,14)~=6 && trj_3(LC_endtime3(i)+tw/2,14)~=6
        dummyD=trj_3((LC_endtime3(i)-tw/2):LC_endtime3(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data3=[DLC_data3;dummyD];
        end    
    end    
end   
%% I-80 trajectories-0400pm-0415pm
% Extract DLC
DLC_data4=[];
LC_endtime4=find(diff(trj_4(:,14))~=0 & diff(trj_4(:,1))==0);
for i=1:length(LC_endtime4)
    if  trj_4(LC_endtime4(i)-tw/2,14)~=6 && trj_4(LC_endtime4(i)+tw/2,14)~=6
        dummyD=trj_4((LC_endtime4(i)-tw/2):LC_endtime4(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data4=[DLC_data4;dummyD];
        end    
    end    
end   
%% I-80 trajectories-0415pm-0430pm
% Extract DLC
DLC_data5=[];
LC_endtime5=find(diff(trj_5(:,14))~=0 & diff(trj_5(:,1))==0);
for i=1:length(LC_endtime5)
    if  trj_5(LC_endtime5(i)-tw/2,14)~=6 && trj_5(LC_endtime5(i)+tw/2,14)~=6
        dummyD=trj_5((LC_endtime5(i)-tw/2):LC_endtime5(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data5=[DLC_data5;dummyD];
        end    
    end    
end   
%% I-80 trajectories-0430pm-0445pm
% Extract DLC
DLC_data6=[];
LC_endtime6=find(diff(trj_6(:,14))~=0 & diff(trj_6(:,1))==0);
for i=1:length(LC_endtime6)
    if  trj_6(LC_endtime6(i)-tw/2,14)~=6 && trj_6(LC_endtime6(i)+tw/2,14)~=6
        dummyD=trj_6((LC_endtime6(i)-tw/2):LC_endtime6(i)+tw/2,:);
        if sum(diff(dummyD(:,14)))==1
            DLC_data6=[DLC_data6;dummyD];
        end    
    end    
end
%% Define game and its player information
% Segment of lane changes
Seg_D1=(0:51:length(DLC_data1)); Seg_D2=(0:51:length(DLC_data2)); Seg_D3=(0:51:length(DLC_data3));
Seg_D4=(0:51:length(DLC_data4)); Seg_D5=(0:51:length(DLC_data5)); Seg_D6=(0:51:length(DLC_data6));

game_D1=g(Seg_D1,DLC_data1,trj_1);  
game_D2=g(Seg_D2,DLC_data2,trj_2); 
game_D3=g(Seg_D3,DLC_data3,trj_3); 
game_D4=g(Seg_D4,DLC_data4,trj_4); 
game_D5=g(Seg_D5,DLC_data5,trj_5); 
game_D6=g(Seg_D6,DLC_data6,trj_6); 

game_N1=NC(trj_1,1); game_N2=NC(trj_2,1); 
game_N3=NC(trj_3,1); game_N4=NC(trj_4,2); 
game_N5=NC(trj_5,2); game_N6=NC(trj_6,2);

YNY1=lag(game_D1,trj_1);YNY2=lag(game_D2,trj_2);YNY3=lag(game_D3,trj_3);
YNY4=lag(game_D4,trj_4);YNY5=lag(game_D5,trj_5);YNY6=lag(game_D6,trj_6);
YNYY1=lag(game_N1,trj_1);YNYY2=lag(game_N2,trj_2);YNYY3=lag(game_N3,trj_3);
YNYY4=lag(game_N4,trj_4);YNYY5=lag(game_N5,trj_5);YNYY6=lag(game_N6,trj_6);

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
    tw=5; % Time Window Horizon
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
            lane_id=clip(1,14);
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
            
            endtime_max=clip(find(max(clip(:,5)),1,'first'),4);
            endtime_min=clip(find(min(clip(:,5)),1,'first'),4);
            
            if max(clip(:,5))-Lane_Pos>=Lane_width/4
                endt=endtime_max;
            elseif Lane_Pos-min(clip(:,5))>=Lane_width/4 
                endt=endtime_min;
            else
                endt=0;
            end
            if endt~=0 
                NLCdata=clip((clip(:,4)>=endt-tw/2) & (clip(:,4)<=endt+tw/2),:);
                if endt>NLCdata(1,4) & endt<NLCdata(end,4) & clip(1,14)~=6
                    m_id=NLCdata(1,1);
                    start_time=NLCdata(1,4);
                    end_time=NLCdata(end,4);
                    break_time=start_time+2.6;
                    t_id=NLCdata(NLCdata(:,4)==break_time,16);
                    lead_id=NLCdata(NLCdata(:,4)==break_time,15);

                    if lead_id~=0 & t_id~=0 & find(Trj(:,1)==t_id,1) & find(Trj(:,1)==lead_id,1)
                     
                        subject_lane=NLCdata(1,14);
                        target_lane=0;
                        
                        %if t_id==NLCdata(end,16)
                            m_v=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),12);
                            t_v=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),12);
                            l_v=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),12);
                            d_mt=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6)-...
                                Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),6);
                            d_ml=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),6)-...
                                Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6);
                            d_ml_i=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==break_time),6)-...
                                Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),6);
                            m_v_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),12);
                            t_v_i=Trj((Trj(:,1)==t_id)&(Trj(:,4)==break_time),12);
                            d_mt_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),6)-...
                                Trj((Trj(:,1)==t_id)&(Trj(:,4)==break_time),6);
                            acc_m=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),13);
                            acc_t=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),13);
                            if ~isempty(t_v_i) & ~isempty(d_ml_i) & ~isempty(d_mt)
                                game_dummy=[m_id,t_id,lead_id,start_time,end_time,subject_lane,...
                                    target_lane,m_v,t_v,l_v,d_mt,d_ml,d_ml_i,m_v_i,t_v_i,d_mt_i,acc_m,acc_t];
                                game=[game;game_dummy];
                            end    
                        %end    
                    end
                end    
            end         
        end    
    end
end

%% Find lane-changing cases
function [game] = g(Seg,LC,Trj)
    game=[];
    for i =1:length(Seg)-1
        m_id=LC(Seg(i)+1,1);
        start_time=LC(Seg(i)+1,4);
        end_time=LC(Seg(i+1),4);
        break_time=start_time+2.6;
        t_id=Trj((Trj(:,1)==m_id) & (Trj(:,4)==break_time),16);
        lead_id=Trj((Trj(:,1)==m_id) & (Trj(:,4)==break_time),15);
        if t_id ~=0 & lead_id~=0 & find(Trj(:,1)==t_id,1) & find(Trj(:,1)==lead_id,1)
            subject_lane=Trj((Trj(:,1)==m_id) & (Trj(:,4)==start_time),14);
            target_lane=Trj((Trj(:,1)==m_id) & (Trj(:,4)==end_time),14);
            
            %if t_id==LC(Seg(i+1),16)
                
                m_v=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),12);
                t_v=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),12);
                l_v=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),12);
                d_mt=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6)-...
                    Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),6);
                d_ml=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==start_time),6)-...
                    Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),6);
                d_ml_i=Trj((Trj(:,1)==lead_id)&(Trj(:,4)==break_time),6)-...
                    Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),6);
                m_v_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),12);
                t_v_i=Trj((Trj(:,1)==t_id)&(Trj(:,4)==break_time),12);
                d_mt_i=Trj((Trj(:,1)==m_id)&(Trj(:,4)==break_time),6)-...
                    Trj((Trj(:,1)==t_id)&(Trj(:,4)==break_time),6);
                acc_m=Trj((Trj(:,1)==m_id)&(Trj(:,4)==start_time),13);
                acc_t=Trj((Trj(:,1)==t_id)&(Trj(:,4)==start_time),13);
                if ~isempty(d_mt)
                    game_dummy=[m_id,t_id,lead_id,start_time,end_time,subject_lane,...
                        target_lane,m_v,t_v,l_v,d_mt,d_ml,d_ml_i,m_v_i,t_v_i,d_mt_i,acc_m,acc_t];
                    game=[game;game_dummy];
                end    
            %end    
        end
    end
end
%% Find yielding and not yielding behaviors (not yielding=1,yielding=0)
function [lag_behavior]=lag(game,Trj)
    lag_behavior=[];
    for k=1:length(game)
        lag=Trj(Trj(:,1)==game(k,2) & Trj(:,4)>=game(k,4) & Trj(:,4)<=game(k,5),:);
        if mean(lag(:,13))<0 & lag(1,12)>min(lag(:,12))
            b_dummy=0;
        else
            b_dummy=1;
        end
        lag_behavior=[lag_behavior;b_dummy];
    end    
end
