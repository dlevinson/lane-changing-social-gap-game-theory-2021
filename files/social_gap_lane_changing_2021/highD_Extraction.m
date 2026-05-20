%% highD trajectory data import
% Separation lane marker identification
clear all; close all; clc;
% [~,lane_marker1]=xlsread('highD.xlsx','N5:O15');
% [~,lane_marker2]=xlsread('highD.xlsx','N26:O36');
% lane_marker=[lane_marker1;lane_marker2];
[~,lane_marker]=xlsread('highD.xlsx','N37:O58');
upper=[]; lower=[];
for k =1:length(lane_marker)
    upper_d=split(lane_marker{k,1},";");
    upper=[upper,upper_d];
    lower_d=split(lane_marker{k,2},";");
    lower=[lower,lower_d];
end
upper_marker=transpose(cellfun(@(a) str2double(a),upper));
lower_marker=transpose(cellfun(@(b) str2double(b),lower));
%% Trajectory data, vehicle class, and driving direction 
D='E:/data';
S=dir(fullfile(D,'*_tracks.csv'));
B=dir(fullfile(D,'*_tracksMeta.csv'));
C={};
% for i=[4:14 25:35]
for i=36:57
    F=fullfile(D,S(i).name); W=fullfile(D,B(i).name);
    T=readtable(F); G=readtable(W);
    G.class = categorical(G.class);
    G.class = renamecats(G.class,{'Car','Truck'},{'1','2'});
    G.class = str2double(string(G.class)); G=table2array(G(:,[1 7]));
    P=table2array(T); 
    class=distrib(P,G);
    P(:,26)=class;
    C=[C,P];
end  
%% LC Extraction and information obtainment
data_D=[]; Case_D=[];
for a=1:size(C,2)
    trj=C{1,a};
    for b=1:length(trj)
        trj(b,4)=trj(b,4)+trj(b,6)/2;       % Lateral Position: Upper left corner to the center of vehicle
        if trj(b,25)==6 || trj(b,25)==7 || trj(b,25)==8
            trj(b,3)=trj(b,3)+trj(b,5);     % Longitudinal Position: Head to rear of vehicle
        end    
    end    
    ID_D=[]; game_D=[]; 
    ID_endtime=[0;find(diff(trj(:,2))~=0)];
    for i =1:length(ID_endtime)-1
        ID_D{i}=trj(ID_endtime(i)+1:ID_endtime(i+1),:);
    end
    for j =1:size(ID_D,2)
        LC_endtime=[0;find(diff(ID_D{j}(:,25))~=0);length(ID_D{j})];
         game=LC(ID_D{j},LC_endtime,upper_marker(a,:),lower_marker(a,:));
         game_D=[game_D;game];
    end
    game_N=setdiff(trj,game_D(:,1:26),'rows','stable');
    
%     [Case_d,indices_d] =Info(game_D,game_N,trj);
%     Case_D=[Case_D,Case_d(indices_d)];
    data_d =Info(game_D,game_N,trj);
    data_D=[data_D;data_d];
end  
% save data_highD1.mat data_D
save data_highD2.mat data_D

% save Case_highD1.mat Case_D
% save Case_highD2.mat Case_D
%% Combine two parts of datasets
load('data_highD1.mat')
data_D1=data_D;
load('data_highD2.mat')
data_D2=data_D;
data_D=[data_D1;data_D2];
save data_highD.mat data_D
%%
load('Case_highD1.mat')
Case_D1=Case_D;
load('Case_highD2.mat')
Case_D2=Case_D;
Case_D=[Case_D1,Case_D2];
save Case_highD.mat Case_D
%% Duration Extraction
Duration=[];
for g=1:length(Case_D)
    Case=Case_D{g};
    t_dummy=length(Case)*0.04;
    Duration=[Duration,t_dummy];
end
D_avg=mean(Duration);
D_std=sqrt(sum((Duration-D_avg).^2)/length(Duration));
D_min=min(Duration); D_max=max(Duration);
%% Make sure the actual time start and end of the stay episode
clear all; close all; clc;
load('data_highD')
data_highD=data_D;
for i=1:length(data_highD)-1
    data_highD(i,4)=999;
end
for j=1:length(data_highD)-1
    if data_highD(j,1)==data_highD(j+1,1) && data_highD(j+1,4)==999
        data_highD(j+1,4)=data_highD(j+1,5)-data_highD(j+1,6)+0.04;
    end    
end
data_highD=[data_highD,ones(length(data_highD),1)]; % 2: left-censored; 1: observed 
for k=1:length(data_highD)
    if data_highD(k,4)==999
        data_highD(k,27)=2;
    end    
end 
%% Assign vehicle class to every case/frame
function vc=distrib(t_data,add_data)
    vc=[];
    for a=1:length(add_data)
        id=find(t_data(:,2)==add_data(a,1));
        vc=[vc;repmat(add_data(a,2),length(id),1)];
    end    
end
%% Find LC games
function game = LC(VID,LCID,upper,lower)
    Tmx=10; Tm=15; game=[];
    if VID(1,25)==2
        Lane_Width=upper(2)-upper(1);
    elseif VID(1,25)==3
        Lane_Width=upper(3)-upper(2);
    elseif VID(1,25)==4
        Lane_Width=upper(4)-upper(3);
    elseif VID(1,25)==6
        Lane_Width=lower(2)-lower(1);
    elseif VID(1,25)==7
        Lane_Width=lower(3)-lower(2);
    elseif VID(1,25)==8
        Lane_Width=lower(4)-lower(3);
    end    
    if length(LCID)>3 
        for i=1:length(LCID)-2
            index=LCID(i+1);
            start_dummy=flip(VID(LCID(i)+1:index,:)); 
            end_dummy=VID(index+1:LCID(i+2),:); 
            trj_dummy=VID(LCID(i)+1:LCID(i+2),:);
            inde=find(diff(trj_dummy(:,25))~=0);
            trj_dummy=[trj_dummy,trj_dummy(:,4)-trj_dummy(inde,4)];
            start_dummy=[start_dummy,start_dummy(:,4)-trj_dummy(inde,4)];
            end_dummy=[end_dummy,end_dummy(:,4)-trj_dummy(inde,4)]; 
            if trj_dummy(1,27)>trj_dummy(end,27)
                startID=index-find(start_dummy(:,27)>=(Lane_Width/2-start_dummy(1,6)/4),1,'first')+1;
                endID=index+find(end_dummy(:,27)<=(-Lane_Width/2+start_dummy(1,6)/4),1,'first');
            else
                startID=index-find(start_dummy(:,27)<=(-Lane_Width/2+start_dummy(1,6)/4),1,'first')+1;
                endID=index+find(end_dummy(:,27)>=(Lane_Width/2-start_dummy(1,6)/4),1,'first');
            end    
            if isempty(startID)
                startID=LCID(i)+1; 
            end
            if isempty(endID)
                endID=LCID(i+2); 
            end
            if endID-startID<=(Tmx*25)
                ind=find(diff(VID(startID:endID,25))~=0);
                trj_dummy=[VID(startID:endID,:),VID(startID:endID,4)-VID(ind,4)];
                if size(trj_dummy,1)<Tm*25
                    Timebase=transpose([flip(-0.04*(1:ind-1)),0,0.04*(1:size(trj_dummy,1)-ind)]);
                    game=[game;trj_dummy,Timebase];
                end    
            elseif endID-startID>(Tmx*25)
                trj_dummy=VID(startID:endID,:);
                ind=find(diff(trj_dummy(:,25))~=0);
                trj_dummy=[trj_dummy,VID(startID:endID,4)-VID(ind,4)];
                start=flip(trj_dummy(1:ind,:)); endo=trj_dummy(ind+1:end,:);
                [~,new_startID]=max(abs(start(:,27))); [~,new_endID]=max(abs(endo(:,27)));
                new_trj_dummy=trj_dummy(ind-new_startID+1:ind+new_endID,:);
                new_ind=find(diff(new_trj_dummy(:,25))~=0);
                if length(new_trj_dummy)<Tm*25
                    Timebase=transpose([flip(-0.04*(1:new_ind-1)),0,0.04*(1:length(new_trj_dummy)-new_ind)]);
                    game=[game;new_trj_dummy,Timebase];
                end 
            end   
        end
    elseif length(LCID)==3
        index=LCID(2);
        start_dummy=flip(VID(1:index,:)); 
        trj_dummy=VID;
        trj_dummy=[trj_dummy,trj_dummy(:,4)-trj_dummy(index,4)];
        start_dummy=[start_dummy,start_dummy(:,4)-trj_dummy(index,4)];
        if trj_dummy(1,27)>trj_dummy(end,27)
            startID=index-find(start_dummy(:,27)>=(Lane_Width/2-start_dummy(1,6)/4),1,'first')+1;
            endID=find(trj_dummy(:,27)<=(-Lane_Width/2+start_dummy(1,6)/4),1,'first');
        else
            startID=index-find(start_dummy(:,27)<=(-Lane_Width/2+start_dummy(1,6)/4),1,'first')+1;
            endID=find(trj_dummy(:,27)>=(Lane_Width/2-start_dummy(1,6)/4),1,'first');
        end    
        if isempty(startID) || startID==0
            startID=1; 
        end
        if isempty(endID)
            endID=length(trj_dummy); 
        end
        if endID-startID<=(Tmx*25) 
            trj_dummy=trj_dummy(startID:endID,:);
            ind=find(diff(trj_dummy(:,25))~=0);
            if ~isempty(ind)
                if size(trj_dummy,1)<Tm*25
                    Timebase=transpose([flip(-0.04*(1:ind-1)),0,0.04*(1:size(trj_dummy,1)-ind)]);
                    game=[game;trj_dummy,Timebase];
                end    
            end
        elseif endID-startID>(Tmx*25)
            trj_dummy=trj_dummy(startID:endID,:);
            ind=find(diff(trj_dummy(:,25))~=0);
            start=flip(trj_dummy(1:ind,:)); endo=trj_dummy(ind+1:end,:);
            [~,new_startID]=max(abs(start(:,27))); [~,new_endID]=max(abs(endo(:,27)));
            new_trj_dummy=trj_dummy(ind-new_startID+1:ind+new_endID,:);
            new_ind=find(diff(new_trj_dummy(:,25))~=0);
            if length(new_trj_dummy)<Tm*25
                Timebase=transpose([flip(-0.04*(1:new_ind-1)),0,0.04*(1:length(new_trj_dummy)-new_ind)]);
                game=[game;new_trj_dummy,Timebase];
            end 
        end         
    end     
end
%% Information obtained
function data=Info(game_D,game_N,trj)
% function [Case_D,indd] =Info(game_D,game_N,trj)
    nonLC_time=1;
    data=[]; indices=[]; indd=[]; Case_D={};
    Seg_D=diff(game_D(:,1));
    Seg_D_index=[0;find(Seg_D~=1)];
    for i=1:length(Seg_D_index)-1
        if length(find(diff(game_D(Seg_D_index(i)+1:Seg_D_index(i+1),25))~=0))==1
            Case_D{end+1}=game_D(Seg_D_index(i)+1:Seg_D_index(i+1),:);
        end    
    end
    Seg_N=diff(game_N(:,1));
    Seg_N_index=[0;find(Seg_N~=1)];
    for j=1:length(Seg_N_index)-1
        Case_N{j}=game_N(Seg_N_index(j)+1:Seg_N_index(j+1),:);
    end
    
    for m=1:size(Case_D,2)
        LC=Case_D{m};
        for n=1:size(Case_N,2)
            Stay=Case_N{n};
            if LC(1,2)==Stay(end,2) && LC(1,1)==(Stay(end,1)+1)
                indices=[indices;m,n];
                break
            end    
        end
    end
    
   for k=1:length(indices)
        nlead=0; nfollow=0;
        LC_dummy=Case_D{indices(k,1)};
        stay_dummy=Case_N{indices(k,2)};
        ind=find(diff(LC_dummy(:,25))~=0);
        tid=LC_dummy(end,18); leadid=LC_dummy(end,17);
        sid=stay_dummy(end,18); fid=stay_dummy(end,17);
        m_type=stay_dummy(end,26);
        t_type=trj(trj(:,2)==tid & trj(:,1)==stay_dummy(end,1),26);
        
        d_lm=trj(trj(:,2)==leadid & trj(:,1)==stay_dummy(end,1),3)-trj(trj(:,2)==leadid & trj(:,1)==stay_dummy(end,1),5)-stay_dummy(end,3);
        if isempty(d_lm)
            d_lm=9999;
            nlead=nlead+1;
        end
        d_mt=stay_dummy(end,3)-stay_dummy(end,5)-trj(trj(:,2)==tid & trj(:,1)==stay_dummy(end,1),3);
        if isempty(d_mt)
            d_mt=9999;
            nfollow=nfollow+1;
            t_type=2;
        end
        dv_lm=trj(trj(:,2)==leadid & trj(:,1)==stay_dummy(end,1),7)-stay_dummy(end,7);
        if isempty(dv_lm)
            dv_lm=9999;
        end
        dv_mt=stay_dummy(end,7)-trj(trj(:,2)==tid & trj(:,1)==stay_dummy(end,1),7);
        if isempty(dv_mt)
            dv_mt=9999;
        end        
        d_fm=trj(trj(:,2)==fid & trj(:,1)==stay_dummy(end,1),3)-trj(trj(:,2)==fid & trj(:,1)==stay_dummy(end,1),5)-stay_dummy(end,3);
        if isempty(d_fm)
            d_fm=9999;
            nlead=nlead+1;
        end
        d_ms=stay_dummy(end,3)-stay_dummy(end,5)-trj(trj(:,2)==sid & trj(:,1)==stay_dummy(end,1),3);
        if isempty(d_ms)
            d_ms=9999;
            nfollow=nfollow+1;
        end
        dv_fm=trj(trj(:,2)==fid & trj(:,1)==stay_dummy(end,1),7)-stay_dummy(end,7);
        if isempty(dv_fm)
            dv_fm=9999;
        end
        dv_ms=stay_dummy(end,7)-trj(trj(:,2)==sid & trj(:,1)==stay_dummy(end,1),7);
        if isempty(dv_ms)
            dv_ms=9999;
        end
        v_long=stay_dummy(end,7);
        subject=trj(trj(:,25)==stay_dummy(end,25) & trj(:,1)==stay_dummy(end,1),:);
        target=trj(trj(:,25)==LC_dummy(end,25) & trj(:,1)==stay_dummy(end,1),:);
        den_subd=size(subject,1)/0.42; den_tard=size(target,1)/0.42;  
        speed_subd=size(subject,1)/sum(1./subject(:,7)); 
        speed_tard=size(target,1)/sum(1./target(:,7));
        den_diff=den_tard-den_subd; speed_diff=speed_tard-speed_subd;
        Avg_Acc=mean(LC_dummy(1:ind,9));
        
        if  m_type==1 && t_type==1
            v_class=1;
        elseif (m_type==1 && t_type==2) || (m_type==2 && t_type==1)     
            v_class=2;
        else
            v_class=3;
        end    
        if  length(stay_dummy)>=nonLC_time*25 && v_class~=3
            if LC_dummy(1,25)>5 % upper or lower lanes decide the direction of distance and speed diff
                if LC_dummy(1,25)<LC_dummy(end,25) % To the Left: 0; To the Right: 1 
                    Direction=1;
                else
                    Direction=0;
                end    
                data=[data;stay_dummy(1,2),tid,leadid,stay_dummy(1,1)*0.04,stay_dummy(end,1)*0.04,(stay_dummy(end,1)-stay_dummy(1,1)+1)*0.04,(LC_dummy(end,1)-LC_dummy(1,1)+1)*0.04,...
                d_lm,d_mt,dv_lm,dv_mt,d_fm,d_ms,dv_fm,dv_ms,v_long,den_diff,speed_diff,LC_dummy(1,25),LC_dummy(end,25),0,2-nlead,2-nfollow,Avg_Acc,v_class,Direction];
            else
                if LC_dummy(1,25)<LC_dummy(end,25) % To the Left: 0; To the Right: 1 
                    Direction=0;
                else
                    Direction=1;
                end 
                data=[data;stay_dummy(1,2),tid,leadid,stay_dummy(1,1)*0.04,stay_dummy(end,1)*0.04,(stay_dummy(end,1)-stay_dummy(1,1)+1)*0.04,(LC_dummy(end,1)-LC_dummy(1,1)+1)*0.04,...
                -d_lm,-d_mt,-dv_lm,-dv_mt,-d_fm,-d_ms,-dv_fm,-dv_ms,-v_long,den_diff,-speed_diff,LC_dummy(1,25),LC_dummy(end,25),0,2-nlead,2-nfollow,-Avg_Acc,v_class,Direction];
            end   
            indd=[indd;indices(k,1)];  
        end
   end    
end