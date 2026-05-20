%% Two players lane-changing game
close all; clear all; clc;
%% Parameters input (Player I for Audi A6; Player J for Toyota RAV4)
L_I=4.932; L_J=4.594;                                       % length (m)
Wid_I=1.874; Wid_J=1.854;                                   % width (m)
Wt_I=1725; Wt_J=1528;                                       % curb weight (kg)
lc_I(1)=1; lc_J(1)=2;                                       % lane choice (1 upper; 2 lower)
v_max=30; acc=2.5; dacc=5;                                  % the maximum speed and acceleration (m/s and m/s2)
X_I(1)=0; X_J(1)=30;                                        % initial position (m)
d(1)=abs(X_I(1)-X_J(1))-L_I/2-L_J/2;                        % initial distance (m)
v_I(1)=0; v_J(1)=0;                                         % initial speed (m/s)
a_I(1)=acc; a_J(1)=0.8*acc;                                 % initial accleration rate (m/s2)
VOT_high=25; VOT_low=10;                                    % value of time (dollars/hour)
SVOL_high=10; SVOL_low=25;                                  % statistical value of life (dollars)
T=120; t=1;                                                 % runtime and time interval
mod=zeros(2,10);                                            % modes of the controller (0 means car-following; 1 means LC acc; 2 means LC dacc) 
%% Warm up for 10 sec
for i=1:t:10
    v_I(i+1)=v_I(i)+acc*t;
    v_J(i+1)=v_J(i)+0.8*acc*t;
    X_I(i+1)=X_I(i)+v_I(i)*t+0.5*acc*t^2;
    X_J(i+1)=X_J(i)+v_J(i)*t+0.5*0.8*acc*t^2;
    d(i+1)=abs(X_I(i+1)-X_J(i+1))-L_I/2-L_J/2;
    a_I(i+1)=acc;
    a_J(i+1)=0.8*acc;
end    
%% Game!
for i=11:t:T
% assume they are in high-density
% Une means Nash Equilibrium point; Uso means System Optimization point.
if mod(1,i)==1
   if (X_I(i)-L_I/2)>(X_J(i)+L_J/2)
      [Une(i+1),Uso(i+1)]=f(Wt_J,Wt_I,v_J(i),v_I(i),v_max,acc,dacc,VOT_high,SVOL_high); 
   elseif (X_J(i)-L_J/2)>(X_I(i)+L_I/2)
      [Une(i+1),Uso(i+1)]=f(Wt_I,Wt_J,v_I(i),v_J(i),v_max,acc,dacc,VOT_high,SVOL_high);    
   end
       if Une(i+1)==1                                       % User optimal controller
           mod(1,i)=1; mod(2,i)=2;
       elseif Une(i+1)==2
           mod(1,i)=1; mod(2,i)=1;
       elseif Une(i+1)==3
           mod(1,i)=0; mod(2,i)=2;
       else
           mod(1,i)=0; mod(2,i)=1;    
       end
%        if Uso(i+1)==1                                     % System optimal controller
%            mod(1,i)=1; mod(2,i)=2;    
%        elseif Uso(i+1)==2
%            mod(1,i)=1; mod(2,i)=1;
%        elseif Uso(i+1)==3
%            mod(1,i)=0; mod(2,i)=2;
%        else
%            mod(1,i)=0; mod(2,i)=1;
%        end
else
    if (X_I(i)-L_I/2)>(X_J(i)+L_J/2)
        [v_J(i+1),X_J(i+1),a_J(i+1)]= g(v_I(i),v_J(i),X_I(i),X_J(i));
        v_I(i+1)=v_I(i);
        X_I(i+1)=X_I(i)+v_I(i)*t;
        a_I(i+1)=0;
        d(i+1)=abs(X_I(i+1)-X_J(i+1))-L_I/2-L_J/2;
    elseif (X_J(i)-L_J/2)>(X_I(i)+L_I/2)
        [v_I(i+1),X_I(i+1),a_I(i+1)]= g(v_J(i),v_I(i),X_J(i),X_I(i));
        v_J(i+1)=v_J(i);
        X_J(i+1)=X_J(i)+v_J(i)*t;
        a_J(i+1)=0;
        d(i+1)=abs(X_I(i+1)-X_J(i+1))-L_I/2-L_J/2;
    end  
end
end
%% Utility optimization function
function [Une,Uso]= f(w1,w2,v1,v2,vmax,acc,dacc,VOT,SVOL)
epsilon=0;                                                  % unknown expanatory variable
A11=0+epsilon;
A12=w1*w2^2/((w1+w2)^2)*(v1-v2)^2*SVOL+epsilon;
A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT+epsilon;
A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT+epsilon;
B11=(0.5*(v2-v1)^2/dacc+0.5*(v2-v1)^2/acc+0.5*(vmax-v2)^2/acc+0.5*(vmax-v2)^2/dacc)/v2*VOT+epsilon;
B12=w1^2*w2/((w1+w2)^2)*(v1-v2)^2*SVOL+epsilon;
B21=(0.5*(v2-v1)^2/dacc+0.5*(v2-v1)^2/acc+0.5*(vmax-v2)^2/acc+0.5*(vmax-v2)^2/dacc)/v2*VOT+epsilon;
B22=0+epsilon;
Ut=[(A11+B11) (A12+B12) (A21+B21) (A22+B22)];
Uso=find (Ut==min(Ut));
    if (A11<A21) && (A12<A22)
        St_I=1;
    elseif (A11>A21) && (A12>A22)
        St_I=2;
    else
        St_I=randi([1, 2], 1);
    end    
    if (B11<B12) && (B21<B22)
        St_J=1;
    elseif (B11>B12) && (B21>B22)
        St_J=2;
    else
        St_J=randi([1, 2], 1);
    end
    if (St_I==1) && (St_J==1)
        Une=1;
    elseif (St_I==1) && (St_J==2) 
        Une=2;
    elseif (St_I==2) && (St_J==1) 
        Une=3;
    else
        Une=4;
    end    
end
%% CF Updating rules (General Motor car-following model)
function[v,X,a]= g(vl,vf,Xl,Xf)
m=0; l=1; c=6; t=1;                                         % model's parameter
v_max=30; v_min=0;                                          % upper and lower limitation of speed
a_max=8; a_min=-8;                                          % upper and lower limitation of acceleration
af=c*(vf^m)/(Xl-Xf)^l*(vl-vf); af=h(af,a_min,a_max);
vf=vf+af*t; vf=h(vf,v_min,v_max);
Xf=Xf+vf*t+0.5*af*(t)^2;
v=vf; X=Xf; a=af;
end
%% Boundary limitation function
function[as]= h(av, ad, au)
    as=min(max(av,ad),au);
end