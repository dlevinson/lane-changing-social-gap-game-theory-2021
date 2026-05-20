%% lane changing microscopic model
clear all; close all; clc;
% Input relative initial conditions
vc=100/3.6; beta1=1.2; beta2=1.1; 
vt=beta1*vc; ve=beta2*vt;
vi(1)=vc; vj(1)=vt; 
Li=3; Lj=3; % the length of vehicle 
m1=1500;m2=1500; alpha=0.01; % Car's mass & kinetic energy trade-off factor
gamma1=1; gamma2=10; % weighting factors of time cost
T=60; % the total duration time
% Position
d0=10; Xj(1)=0; Xi(1)=Xj(1)+Lj+d0; % start from the rear of vehicle j
% Decision reaction time
% ri=round(normrnd(0.71,0.16),1);
% rj=round(normrnd(0.71,0.16),1); 
ri=0.9;rj=0.9;
% Acceleration rate
ai=5;aj=2.5;
% Decision-making index & aggressiveness index
DMi=1; DMj=0;% (DM factor) 1 represents taking actions, while 0 represents not taking actions
q=0.5; % drivers are more aggressive with the increasing of q
% MADR conditions (obey the normal distribution)
pd= truncate(makedist('Normal','mu',8.45,'sigma',1.40),4.23,12.68);
% Time interval
dt=0.1;
t= 0.1:dt:T;
nt=length(t);
%% Microscopic utility model
% vehicle i updating rules
for i=1:nt 
    if  t(i) <= ri
        Xi(i+1)=Xi(i)+DMi*(dt*vi(1))+(1-DMi)*(dt*vi(1));
        vi(i+1)=DMi*vi(i)+(1-DMi)*vi(i);
    elseif  t(i) <= (ri+(beta1-1)*vi(1)/ai)
        Xi(i+1)=Xi(i)+DMi*(vi(1)*dt+0.5*ai*dt^2)+(1-DMi)*(dt*vi(1));
        vi(i+1)=DMi*(vi(i)+ai*dt)+(1-DMi)*vi(i);
    else
        Xi(i+1)=Xi(i)+DMi*(beta1*vi(1)*dt)+(1-DMi)*(dt*vi(1));
        vi(i+1)=DMi*vi(i)+(1-DMi)*vi(i);
    end
end

% vehicle j updating rules
for j=1:nt 
    if  t(j) <= rj
        Xj(j+1)=Xj(j)+DMj*(dt*vj(1))+(1-DMj)*(dt*vj(1));
        vj(j+1)=DMj*vj(j)+(1-DMj)*vj(j);
    elseif  t(j) <= (rj+(beta2-1)*vj(1)/aj)
        Xj(j+1)=Xj(j)+DMj*(vj(1)*dt+0.5*aj*dt^2)+(1-DMj)*(dt*vj(1));
        vj(j+1)=DMj*(vj(j)+aj*dt)+(1-DMj)*vj(j);
    elseif  t(j) <= (rj+2*(beta2-1)*vj(1)/aj)
        Xj(j+1)=Xj(j)+DMj*(beta2*vj(1)*dt-0.5*aj*dt^2)+(1-DMj)*(dt*vj(1));
        vj(j+1)=DMj*(vj(j)-aj*dt)+(1-DMj)*vj(j);
    else
        Xj(j+1)=Xj(j)+DMj*(dt*vj(1))+(1-DMj)*(dt*vj(1));
        vj(j+1)=DMj*vj(j)+(1-DMj)*vj(j);
    end
end
% Safety cost
if DMi==1
    for k=1:nt
        dX(k)=Xi(k)-Xj(k);
        dv(k)=vi(k)-vj(k);
        DRAC(k)=(dv(k))^2/((Xi(k)-Xj(k))-Li);
        if DRAC(k)>0
            b=1;
        else 
            b=0;
        end
        p(k)= cdf(pd,DRAC(k));
        Us(k)=b*p(k)*alpha*(m1*m2/(m1+m2)*(dv(k))^2);
    end
    Usum=-sum(Us)/2;
else
    Usum=0;
end    
% Travel time cost
SDLi=(1-beta1)*ri-(beta1-1)^2*vi(1)/(2*ai)+(beta1-1)*T;
SDLj=(1-beta2)*rj-(beta2-1)^2*vj(1)/(2*aj)+(beta2-1)*T;
if DMi==0;
    Uti=-(gamma1*T+gamma2*SDLi);
else
    Uti=-(gamma1*T);
end
if DMj==0;
    Utj=-(gamma1*T+gamma2*SDLj);
else
    Utj=-(gamma1*T);
end


