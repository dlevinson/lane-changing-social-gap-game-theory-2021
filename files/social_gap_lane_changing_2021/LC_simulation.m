% Data input
clear all; close all; clc;
% table_name='trajectories_0750am_0805am.csv';
% table_name='trajectories_0805am_0820am.csv';
table_name='trajectories_0820am_0835am.csv';
dat=unique(readtable(table_name),'rows','stable');
veh_id=table2array(dat(:,1));                                               % vehicle ID
time=table2array(dat(:,2));                                                 % time
X=table2array(dat(:,3));                                                    % position
lv=table2array(dat(:,4));                                                   % vehicle length
veh_class=table2array(dat(:,5));                                            % vehicle class
v=table2array(dat(:,6));                                                    % velocity
a=table2array(dat(:,7));                                                    % acceleration
ln_id=table2array(dat(:,8));                                                % lane ID
p_id=table2array(dat(:,9));                                                 % preceding VID
f_id=table2array(dat(:,10));                                                % following VID
hs= table2array(dat(:,11));                                                 % space highway
% Select one random vehicle and load its information
vu_id=unique(veh_id); 
sel_vid=vu_id(randperm(length(vu_id),1));                                   % randomly selected VID
vs_info=[];
for i=1:length(veh_id)                                                      % obtain information about rs VID
    if veh_id(i)==sel_vid  
        dummy=[veh_id(i),time(i),X(i),lv(i),veh_class(i),v(i),a(i),ln_id(i),p_id(i),f_id(i),hs(i)];
        vs_info=[vs_info; dummy];
    end
end
% find the opponent
ts=vs_info(1,2); tf=vs_info(end,2);
t=ts:0.1:tf;
row_s=find(ts==time,1); row_f=find(tf==time,1,'last');    
v_info=table2array(dat(row_s:row_f,:));      
vd_info=diff(v_info);
par_num=[0;find(round(vd_info(:,2),1)==0.1);length(v_info)];                % partition number of different time intervals
for i=1:length(par_num)-1
    tr=v_info(par_num(i)+1:par_num(i+1),:);                                 % truncated information by time
    X_dif=(tr(:,3)-vs_info(i,3));
    Xs_dif=sort(abs(X_dif));                                                % sorted absolute displacement difference
    veh_n(i)=find(abs(X_dif)==Xs_dif(1));
    veh_n1(i)=find(abs(X_dif)==Xs_dif(2),1); veh_n2(i)=find(abs(X_dif)==Xs_dif(3),1); % find the nearest two vehicles with the subject
    if tr(veh_n1(i),8)~=tr(veh_n(i),8)
        if tr(veh_n1(i),8)~=tr(veh_n2(i),8)
            if tr(veh_n1(i),8)~=tr(veh_n(i),8)
                veh_op(i)=tr(veh_n1(i),1);
            elseif tr(veh_n2(i),8)~=tr(veh_n(i),8)
                veh_op(i)=tr(veh_n2(i),1);
            end
        else
            if tr(veh_n1(i),8)~=tr(veh_n(i),8)
                veh_op(i)=tr(veh_n1(i),1);
            else
                veh_op(i)=0;
            end    
        end
    else
                veh_op(i)=tr(veh_n1(i),1);
    end 
end    
for j=1:length(t)
    com_id=find(round(v_info(:,1))==round(veh_op(j)));
    com_t=find(round(v_info(:,2),2)==round(t(j),2));
    if isempty(intersect(com_id,com_t))==0                                  % the opponent's ID (0 means there is no opponent)
        veh_ints(j)=intersect(com_id,com_t);
    else
        veh_ints(j)=0;
    end    
end
%% The game scenario (simulated LC manoeuvre)
for i=1:length(t)
    pl_I(i,:)=vs_info(i,:);                                                 % player I information
    if veh_ints(i)~=0
        pl_J(i,:)=v_info(veh_ints(i),:);                                    % player J information
    else
        pl_J(i,:)=zeros(1,11);
    end  
end
stg_I(1)=randi([0 1],1); stg_J(1)=randi([0 1],1);                           % Initial co-op strategy condition (0-D, 1-C)
for j=1:length(t)-1
    if stg_I(j)==1
        if stg_J(j)==1
            game_sc(j)=1;                                                   % game scenario 1-4
        else
            game_sc(j)=2; 
        end
    else
        if stg_J(j)==1
            game_sc(j)=3;
        else
            game_sc(j)=4; 
        end
    end
    [Ri,Si,Ti,Pi,Rj,Sj,Tj,Pj]=f(pl_I(j,5),pl_J(j,5),pl_I(j,3),pl_I(j,6),pl_J(j,3),pl_J(j,6));
    Ui_op=min([Ri Si Ti Pi]); Uj_op=min([Rj Sj Tj Pj]);
    if Ui_op==Ri || Ui_op==Si
        stg_I(j+1)=1;
    else
        stg_I(j+1)=0;
    end
    if Uj_op==Rj || Ui_op==Tj
        stg_J(j+1)=1;
    else
        stg_J(j+1)=0;
    end
end
lane_s(1)=vs_info(1,8);
for k=1: length(stg_I)-1
    if stg_I(k+1)==0 && lane_s(k)==2
        lane_s(k+1)=1;
    elseif stg_I(k+1)==0 && lane_s(k)==1
        lane_s(k+1)=2;
    elseif stg_I(k+1)==1 && lane_s(k)==2
        lane_s(k+1)=2;
    elseif stg_I(k+1)==1 && lane_s(k)==1
        lane_s(k+1)=1;
    end
end   
%% Plot and compare lane occupancy by time
y1=vs_info(:,8); y2=(lane_s)';
figure
plot(t,y1,t,y2)
title('Lane occupancy with one single vehicle')
xlabel('Time/sec')
xlim([ts tf])
ylabel('Lane')
ylim([0 3])
yticks([1 2])
legend('Real-time data','Simulated data','location','bestoutside')
%% Driver utility function
function[U1_i,U2_i,U3_i,U4_i,U1_j,U2_j,U3_j,U4_j]=f(class_i,class_j,Xi,vi,Xj,vj)
v_lim=65*1.61/3.6; X_lim=700; acc=3.5;
    if class_i==class_j
        wI_dist=0.5;                                                        % delta v distributed weighting factor
        wJ_dist=0.5;
    else
        if class_i==3
            wI_dist=0.25;
            wJ_dist=0.75;
        else
            wI_dist=0.75;
            wJ_dist=0.25;
        end    
    end
    if class_i==2
        VOT_i=12.5;                                                         % 12(personal)*95.4%+22.9(business)*4.6%
    else
        VOT_i=24.7;                                                         % VTTS Table.4 
    end  
    if class_j==2
        VOT_j=12.5;
    else
        VOT_j=24.7;
    end 
    delta_vI=abs(wI_dist*(vi-vj));                                          % delta v of both
    delta_vJ=abs(wJ_dist*(vi-vj));
    syms x
    ti_acc=double(solve(0.5*acc*x^2+vi*x==(X_lim-Xi),x>0));
    tj_acc=double(solve(0.5*acc*x^2+vj*x==(X_lim-Xj),x>0));
    if X_lim-Xi<=(v_lim^2-vi^2)/(2*acc)
        ts_dI=(X_lim-Xi)/vi-ti_acc;
    else
        ts_dI=(X_lim-Xi)/vi-(v_lim-vi)/acc-((X_lim-(v_lim^2-vi^2)/(2*acc))/v_lim);
    end
    if X_lim-Xj<=(v_lim^2-vj^2)/(2*acc)
        ts_dJ=(X_lim-Xj)/vj-tj_acc;
    else
        ts_dJ=(X_lim-Xj)/vj-(v_lim-vj)/acc-((X_lim-(v_lim^2-vj^2)/(2*acc))/v_lim);
    end
    U1_i=(delta_vI/30.95)^4.57*1700000+(delta_vI/30.14)^2.62*408000; 
    U1_j=(delta_vJ/30.95)^4.57*1700000+(delta_vJ/30.14)^2.62*408000;        
    U2_i=(delta_vI/30.95)^4.57*1700000+(delta_vI/30.14)^2.62*408000; 
    U2_j=(delta_vJ/30.95)^4.57*1700000+(delta_vJ/30.14)^2.62*408000+ts_dJ/3600*VOT_j;
    U3_i=(delta_vI/30.95)^4.57*1700000+(delta_vI/30.14)^2.62*408000+ts_dI/3600*VOT_i; 
    U3_j=(delta_vJ/30.95)^4.57*1700000+(delta_vJ/30.14)^2.62*408000;        
    U4_i=(delta_vI/30.95)^4.57*1700000+(delta_vI/30.14)^2.62*408000+ts_dI/3600*VOT_i; 
    U4_j=(delta_vJ/30.95)^4.57*1700000+(delta_vJ/30.14)^2.62*408000+ts_dJ/3600*VOT_j;     
end  

