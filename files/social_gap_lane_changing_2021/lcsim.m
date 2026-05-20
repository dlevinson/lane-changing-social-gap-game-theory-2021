close all; clear all; clc;
%% Initial Input
% Assume a one-way two-lanes ring track i.e. 10km track
L=10000;                                            % Track length in meter 
n=400;                                              % Vehicle number
t=3601; dt=1;                                       % Total runtime in second
Pcl=0.5;                                            % Percentage of cars driving in the current lane
ncl=Pcl*n*ones(1,(t-1)/60+2); ntl=n-ncl;            % vehicle number in each lane; ncl: current lane, ntl: target lane
Lv=4;                                               % Vehicle Length
Pc=0.5;                                             % Initial percentage of Drivers choose cooperation
Pd=1-Pc;                                            % Initial percentage of Drivers choose defection
nc=n*Pc*ones(1,t); nd=n-nc;
co=ones(1,n);                                       % 1 represents cooperation; 0 represents defection
index=randperm(n);
for i=1: nd
    co(index(i))=0;
end
check=sum(co);                                      % check whether it generates appropriate numbers
lc=[zeros(1,ncl(1)) ones(1,ntl(1))];                % 0 represents current lane; 1 target lane
% Assume the vehicles' position is represented by its central point
% Assume to pick one vehicle's position as the start point
X0=[0:10:(5*n-10) 5:20:(10*n-15)];
X=repmat(X0,(t/dt),1);
vc0=80/3.6; vt0=100/3.6;                            % Initial speed set
v=[vc0*ones((t/dt),ncl(1)) vt0*ones((t/dt),ntl(1))]; % Velocities in meter per second
a=0*ones((t/dt),n);                                 % Accelerations in meter per second square
%% Payoff and Utility function
R=-3; S=1; T=3; P=-8;
s1=(P-S)/(P+R-S-T); s2=-(T-R)/(P+R-S-T);            % Possibilities to adopt strategies
%% Lane changing maneuver
lcr=10; tu=60; % lane-change rate at every interval tu(%)
nlc=0; % Number of LC vehicles
a0=4; % Acceleration rate
for i=1:tu:t
    nc=ncl((i-1)/60+1);
    rs=sort(randperm(nc,round(lcr/100*nc)), 'ascend'); % Randomly pick cars to LC
    v1=v; X1=X; a1=a;
    for j=1:length(rs)
        ra=rand(1,1);
        rb=rand(1,1);
        for k=(ncl((i-1)/60+1)+1):n                    % Find the opponent's index
            if X1(i,rs(j))-X1(i,k)>=0
                di(k-ncl((i-1)/60+1))=X1(i,rs(j))-X1(i,k);
            else
                di(k-ncl((i-1)/60+1))=X1(i,rs(j))-X1(i,k)+L;
            end    
            if (di(k-ncl((i-1)/60+1))>=Lv) && (di(k-ncl((i-1)/60+1))<=12*Lv)
                dis(k-ncl((i-1)/60+1))=di(k-ncl((i-1)/60+1));
            else
                dis(k-ncl((i-1)/60+1))=inf;
            end    
        end
        mat=sort(dis,'ascend');
        ks=find(di==mat(1))+ncl((i-1)/60+1);
        if isempty(ks)==0
            if X1(i,rs(j))-X1(i,ks)>=0 
                df= X1(i,rs(j))-X1(i,ks);
            else
                df= X1(i,rs(j))-X1(i,ks)+L;
            end
            if ks==n
                if X1(i,ncl((i-1)/60+1)+1)-X1(i,rs(j))>=0 
                    dp=X1(i,ncl((i-1)/60+1)+1)-X1(i,rs(j));
                else
                    dp=X1(i,ncl((i-1)/60+1)+1)-X1(i,rs(j))+L;
                end
            else    
                if X1(i,ks+1)-X1(i,rs(j))>=0 
                    dp=X1(i,ks+1)-X1(i,rs(j));
                else
                    dp=X1(i,ks+1)-X1(i,rs(j))+L;
                end
            end
            if (co(ks) == 0) 
                a1(i,ks)=a0;
            end    
            if (co(rs(j)) == 0) && (df>=Lv) && (dp>=0.5*a0+Lv)
                a1(i,rs(j))=a0;
                lc(rs(j))=1;
                nlc=nlc+1;
                v1=[v1(:, 1:(rs(j)-1)) v1(:, (rs(j)+1):ks) v1(:, rs(j)) v1(:, (ks+1):n)];
                X1=[X1(:, 1:(rs(j)-1)) X1(:, (rs(j)+1):ks) X1(:, rs(j)) X1(:, (ks+1):n)]; % Updating lane location change
                a1=[a1(:, 1:(rs(j)-1)) a1(:, (rs(j)+1):ks) a1(:, rs(j)) a1(:, (ks+1):n)];
            end
            if ra<= s1    % According to Nash Equilibrium, change the strategy for the next game
                co(rs(j))=1;   
            else 
                co(rs(j))=0;        
            end
            if rb<= s1
                co(ks)=1;   
            else 
                co(ks)=0;        
            end
        end     
    end
    ncl((i-1)/60+2)=ncl((i-1)/60+1)-nlc; ntl((i-1)/60+2)=n-ncl((i-1)/60+2);
    nlc=0;
    [v,X,a]=f(n,ncl((i-1)/60+1),v1,X1,a1,i,L);
end
%% Plot numbers of vehicles in each lane
plot(1:(t-1)/60+1, ncl(1:(t-1)/60+1),'-o',1:(t-1)/60+1, ntl(1:(t-1)/60+1),'-x');
lgd=legend('current lane','target lane');
set(lgd,'location','BestOutside');
title ('Record of the numbers of vehicles')
xlabel ('Time Interval of LC (min)')
ylabel ('Numbers of vehicles in each lane (veh)')
%% Plot flow, ave.speed, density versus the time interval
for i=1:tu:t
    Vavc((i-1)/60+1)=mean(v(i,1:ncl((i-1)/60+1)))*3.6;
    Vavt((i-1)/60+1)=mean(v(i,ncl((i-1)/60+1)+1:n))*3.6;
    rhoc((i-1)/60+1)=(ncl((i-1)/60+1))/L*1000;
    rhot((i-1)/60+1)=(ntl((i-1)/60+1))/L*1000;
    fc((i-1)/60+1)=Vavc((i-1)/60+1)* rhoc((i-1)/60+1);
    ft((i-1)/60+1)=Vavt((i-1)/60+1)* rhot((i-1)/60+1);
end
% plot(1:(t-1)/60+1, Vavc(1:(i-1)/60+1),'-o',1:(t-1)/60+1, Vavt(1:(i-1)/60+1),'-x');
% lgd=legend('current lane','target lane');
% set(lgd,'location','BestOutside');
% title ('Average speed in each lane')
% xlabel ('Time Interval of LC (min)')
% ylabel ('Numbers of vehicles in each lane (km/h)')

% plot(1:(t-1)/60+1, rhoc(1:(i-1)/60+1),'-o',1:(t-1)/60+1, rhot(1:(i-1)/60+1),'-x');
% lgd=legend('current lane','target lane');
% set(lgd,'location','BestOutside');
% title ('Density in each lane')
% xlabel ('Time Interval of LC (min)')
% ylabel ('Numbers of vehicles in each lane (veh/km)')

% plot(1:(t-1)/60+1, fc(1:(i-1)/60+1),'-o',1:(t-1)/60+1, ft(1:(i-1)/60+1),'-x');
% lgd=legend('current lane','target lane');
% set(lgd,'location','BestOutside');
% title ('Traffic flow in each lane')
% xlabel ('Time Interval of LC (min)')
% ylabel ('Numbers of vehicles in each lane (veh/h)')
%% CF Updating rules (General Motor car-following model)
function[v,X,a]= f(ne,nr,vi,Xi,ai,ti,L0)
m=0; l=1; c=6;% model's parameter
dt=1; 
aup=8; alo=-8; % Upper and lower limitation of acceleration
vcl=100/3.6; vtl=120/3.6; vl=0; % Upper and lower limitation of acceleration
for i=1:dt:ti-1 % Every time interval
    for j=1:nr-1  % every vehicle in current lane
        vi(i+1,j)=vi(i,j)+ai(i,j)*dt; vi(i+1,j)=g(vi(i+1,j),vl,vcl);
        vi(i+1,nr)=vi(i,nr)+ai(i,nr)*dt; vi(i+1,nr)=g(vi(i+1,j),vl,vcl);
        Xi(i+1,j)=Xi(i,j)+vi(i,j)*dt+0.5*ai(i,j)*(dt)^2;
        Xi(i+1,nr)=Xi(i,nr)+vi(i,nr)*dt+0.5*ai(i,nr)*(dt)^2;
        if Xi(i+1,j)>=L0
            Xi(i+1,j)=Xi(i+1,j)-L0;
        end
        if Xi(i+1,nr)>=L0
            Xi(i+1,nr)=Xi(i+1,nr)-L0;
        end
        ai(i+1,j)=c*(vi(i+1,j).^m)/(Xi(i,j+1)-Xi(i,j)).^l*(vi(i,j+1)-vi(i,j)); ai(i+1,j)=g(ai(i+1,j),alo,aup);
        ai(i+1,nr)=c*(vi(i+1,nr).^m)/(Xi(i,1)-Xi(i,nr)).^l*(vi(i,1)-vi(i,nr)); ai(i+1,nr)=g(ai(i+1,nr),alo,aup);
    end
    for j=nr+1:ne-1  % every vehicle in target lane
        vi(i+1,j)=vi(i,j)+ai(i,j)*dt; vi(i+1,j)=g(vi(i+1,j),vl,vtl);
        vi(i+1,ne)=vi(i,ne)+ai(i,ne)*dt; vi(i+1,ne)=g(vi(i+1,j),vl,vtl);
        Xi(i+1,j)=Xi(i,j)+vi(i,j)*dt+0.5*ai(i,j)*(dt)^2;
        Xi(i+1,ne)=Xi(i,ne)+vi(i,ne)*dt+0.5*ai(i,ne)*(dt)^2;
        if Xi(i+1,j)>=L0
            Xi(i+1,j)=Xi(i+1,j)-L0;
        end
        if Xi(i+1,ne)>=L0
            Xi(i+1,ne)=Xi(i+1,ne)-L0;
        end
        ai(i+1,j)=c*(vi(i+1,j).^m)/(Xi(i,j+1)-Xi(i,j)).^l*(vi(i,j+1)-vi(i,j)); ai(i+1,j)=g(ai(i+1,j),alo,aup);
        ai(i+1,ne)=c*(vi(i+1,ne).^m)/(Xi(i,nr+1)-Xi(i,ne)).^l*(vi(i,nr+1)-vi(i,ne)); ai(i+1,ne)=g(ai(i+1,ne),alo,aup);
    end
end
v=vi; X=Xi; a=ai;
 
end
%% Boundary limitation function
function[as]= g(av, ad, au)
    as=min(max(av,ad),au);
end