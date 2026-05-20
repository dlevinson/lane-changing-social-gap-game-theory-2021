%% Data input
clear all; close all; clc;
%table_name='trajectories-0750am-0805am.csv';
%table_name='trajectories-0805am-0820am.csv';
table_name='trajectories-0820am-0835am.csv';
dat=unique(readtable(table_name),'rows','stable');
veh_id=table2array(dat(:,1));                                               % vehicle ID
time=table2array(dat(:,2));                                                 % time
X=table2array(dat(:,3));                                                    % position
lv=table2array(dat(:,6));                                                   % vehicle length
v=table2array(dat(:,7));                                                    % velocity
a=table2array(dat(:,8));                                                    % acceleration
ln_id=table2array(dat(:,9));                                                % lane ID
p_id=table2array(dat(:,10));                                                % preceding VID
f_id=table2array(dat(:,11));                                                % following VID
lcb=table2array(dat(:,14));                                                 % change lane or not
dat=table2array(dat);
id_threshold=dat(end,1);
%% Extract LC maneuvers 
lc=find(lcb==1);                                                            
t_1=2; t_2=4; dt=0.1;                                                       % time threshold to extract
slc=2; mlc=0; nlc=0;
info_lc=zeros(1,5); info_sy=zeros(1,5);
% Discretionary LC
for i=1:length(lc)
    info = [time(lc) veh_id(lc) f_id(lc) ln_id(lc-1) ln_id(lc)];            % information of trajactories
    info( any(~info,2), : ) = [];
    info = info((info(:,4)<=6) & (info(:,5)<=6) & (info(:,3)<=id_threshold),:);
end
% LC types
for j=2:length(info)-1
    if ((info(j+1,2)==info(j,2) && info(j+1,5)==info(j,4) && info(j+1,1)-info(j,1)<t_1)) || ...
       ((info(j-1,2)==info(j,2) && info(j-1,5)==info(j,4) && info(j,1)-info(j-1,1)<t_1)) 
        nlc=nlc+1;
        info_sy=[info_sy;info(j,:)];
    elseif ((info(j+1,2)==info(j,2)) && (info(j+1,1)-info(j,1)<t_2)) || ((info(j-1,2)==info(j,2)) && (info(j,1)-info(j-1,1)<t_2))
        mlc=mlc+1;
    else
        slc=slc+1;
        info_lc=[info_lc;info(j,:)];
    end    
end
info_sy=info_sy(2:end,:);
info_lc=[info(1, :); info_lc(2:end,:); info(end, :)];
% LC Information summary
mc_info=zeros(1,14); tc_info=zeros(1,14); initial_info=zeros(1,28); 
period=4/dt;
for i=1: length(info_lc)
    mid(i)=find((dat(:,1)==info_lc(i,2)) & (dat(:,2)==info_lc(i,1)));
    tid(i)=find((dat(:,1)==info_lc(i,3)) & (dat(:,2)==info_lc(i,1)));
    for j=(mid(i)-period):mid(i)
        mc_info=[mc_info;dat(j,:)];
    end 
    for k=(tid(i)-period):tid(i)
        tc_info=[tc_info;dat(k,:)];
    end 
end
mc_info=mc_info(2:end,:); tc_info=tc_info(2:end,:);
initial_info=[mc_info(:,1:3) mc_info(:,6:9) tc_info(:,1:3) tc_info(:,6:9)];
for i=1:length(info_lc)
    t_st(i)=find((initial_info(:,1)==info_lc(i,2)) & (initial_info(:,8)==info_lc(i,3)),1,'first'); % game start time
    t_ed(i)=find((initial_info(:,1)==info_lc(i,2)) & (initial_info(:,8)==info_lc(i,3)) ...
            & (initial_info(:,2)==info_lc(i,1)));                                                  % game finish time
end
final_info=cell(length(t_st),1);
for j=1:length(t_st)
    dummy=initial_info(t_st(j):t_ed(j),:);
    final_info{j}=dummy;
end     
%% Strategy identification
acc=0; dacc=0; na=0; y=0; ny=0;
a_thres=2; d_thres=-3;
for i=1:length(final_info)
%    if  (final_info{i,1}(1,5) > final_info{i,1}(end,5)) && (any(final_info{i,1}(:,6)<d_thres))
    if  (final_info{i,1}(end,5) / final_info{i,1}(1,5)<0.9) && (any(final_info{i,1}(:,6)<d_thres))
        dacc=dacc+1;
        final_info{i,2}=0;
%    if  (final_info{i,1}(1,5) < final_info{i,1}(end,5)) && (any(final_info{i,1}(:,6)>a_thres))
    elseif (final_info{i,1}(end,5) / final_info{i,1}(1,5)>1.1) && (any(final_info{i,1}(:,6)>a_thres))
%    else
        acc=acc+1;
        final_info{i,2}=1;
     else
        na=na+1;
        final_info{i,2}=[];
    end
%    if (final_info{i,1}(1,12) > final_info{i,1}(end,12)) && (any(final_info{i,1}(:,13)<d_thres))
    if (final_info{i,1}(end,12) / final_info{i,1}(1,12)<0.9) && (any(final_info{i,1}(:,13)<d_thres))
        y=y+1;
        final_info{i,3}=1;
%    elseif (final_info{i,1}(1,12) < final_info{i,1}(end,12)) && (any(final_info{i,1}(:,13)>a_thres))
    else
        ny=ny+1;
        final_info{i,3}=0;
%    else
%        na=na+1;
%        final_info{i,3}=[];
    end   
end
emptycells = cellfun(@isempty, final_info);
final_info(any(emptycells(:,2), 2), :) = [];
%final_info(any(emptycells(:,2)|emptycells(:,3), 2), :) = [];

%final_info(any(emptycells(:,3), 2), :) = [];
% for i=1:length(final_info)
%     if (final_info{i,1}(1,12) < final_info{i,1}(end,12)) && (any(final_info{i,1}(:,13)>a_thres))
%         ny=ny+1;
%         final_info{i,2}=1;
%     else
%         y=y+1;
%         final_info{i,2}=2;
%     end   
% end 
%% Model validation
error=zeros(1,4); ST=zeros(1,14);
for beta=4.7*10^(-8):4.7*10^(-8)
    for i=1:length(final_info)
        [NE_M(i), NE_T(i), SO_M(i), SO_T(i), A11(i), A12(i), A21(i), A22(i),...
        B11(i), B12(i), B21(i), B22(i)]=f(beta,final_info{i,1}(1,5),final_info{i,1}(1,12),...
        (final_info{i,1}(1,3)-final_info{i,1}(1,10)-0.5*(final_info{i,1}(1,4)+final_info{i,1}(1,11))));
    end
    strategy=[A11;A12;A21;A22;B11;B12;B21;B22];
    out_opt=[final_info{:,2}; final_info{:,3}; NE_M; NE_T; SO_M; SO_T; strategy]';
    ST=[ST; out_opt];
    RMSE_NEM=sqrt(mean((out_opt(:,3)-out_opt(:,1)).^2)); RMSE_NET=sqrt(mean((out_opt(:,4)-out_opt(:,2)).^2)); 
    RMSE_SOM=sqrt(mean((out_opt(:,5)-out_opt(:,1)).^2)); RMSE_SOT=sqrt(mean((out_opt(:,6)-out_opt(:,2)).^2));
    dummy=[RMSE_NEM RMSE_NET RMSE_SOM RMSE_SOT];
    error=[error;dummy];
end
error=error(2:end,:); 
ST=ST(2:end,:);

%% Utility optimization function
function [Un1,Un2,Us1,Us2,A11,A12,A21,A22,B11,B12,B21,B22]= f(beta,v1,v2,d0)
epsilon=0;                                                                  % unknown expanatory variable
r_T=1.5;                                                                    % human reaction time
vd=v1-v2; CS=987624; acc=3; dacc=2.5; VOT=25; vmax=20; vmin=10;
if v1-v2 >0
    TTC1=d0/vd;
     if TTC1>8
         TTC1=8;
     end
    Pc=exp(-(TTC1^2)/r_T);
else
    Pc=0;
end   
A11=0+epsilon;
A12=Pc*CS*0.5*0.5*beta+epsilon;
B12=Pc*CS*0.5*0.5*beta+epsilon;
B22=0+epsilon;  
A21=0.5*(((vmax-v1)/acc+((vmax-v1)/dacc))*(vmax-v1)+(((v1-vmin)/dacc+(v1-vmin)/acc))*(v1-vmin))/v2*VOT/3600*0.5+epsilon;
A22=0.5*(((vmax-v1)/acc+((vmax-v1)/dacc))*(vmax-v1)+(((v1-vmin)/dacc+(v1-vmin)/acc))*(v1-vmin))/v2*VOT/3600*0.5+epsilon;
B11=0.5*(((v2-vmin)/dacc+((v2-vmin)/acc))*(v2-vmin)+((vmax-v2)/acc+((vmax-v2)/dacc))*(vmax-v2))/v2*VOT/3600*0.5+epsilon;
B21=0.5*(((v2-vmin)/dacc+((v2-vmin)/acc))*(v2-vmin)+((vmax-v2)/acc+((vmax-v2)/dacc))*(vmax-v2))/v2*VOT/3600*0.5+epsilon;
Ut=[(A11+B11) (A12+B12) (A21+B21) (A22+B22)];
Uso=find (Ut==min(Ut));
p_ra=rand(1,1); q_ra=rand(1,1);
if Uso==1
    Us1=1; Us2=1;
elseif Uso==2
    Us1=1; Us2=0;
elseif Uso==3
    Us1=0; Us2=1;
elseif Uso==4
    Us1=0; Us2=0;
end   
    if (A11<=A21) && (A12<=A22)                                             % pure NE strategy
        Un1=1;  
    elseif (A11<=A21) && (A12<=A22)
        Un1=0;     
    else                                                        
        syms p;                                                             % mixed NE strategy
        Usl1=double(solve((p*B11+(1-p)*B21) == (p*B12+(1-p)*B22),p));
        if p_ra>Usl1
            Un1=0;
        else
            Un1=1;
        end    
    end    
    if (B11<=B12) && (B21<=B22)
        Un2=1;  
    elseif (B11>=B12) && (B21>=B22)
        Un2=0;     
    else
        syms q;
        Usl2=double(solve((q*A11+(1-q)*A12) == (q*A21+(1-q)*A22),q));
        if q_ra>Usl2
            Un2=0;
        else
            Un2=1;
        end    
    end     
end