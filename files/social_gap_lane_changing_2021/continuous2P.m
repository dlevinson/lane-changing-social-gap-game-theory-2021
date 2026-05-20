%% Two players continuous lane-changing game
close all; clear all; clc;
% Parameters input (Player I for Audi A6; Player J for Toyota RAV4)
L_I=4.932; L_J=4.594;                                       % length (m)
Wt_I=1725; Wt_J=1528;                                       % curb weight (kg)
v_max=120/3.6; v_min=80/3.6;                                % the speed limit and acceleration (m/s and m/s2)
X_I(1)=50; X_J(1)=0;                                        % initial position (m)
s(1)=X_I(1)-X_J(1)-0.5*(L_I+L_J);                           % initial distance (m)
v_I(1)=100/3.6; v_J(1)=100/3.6;                             % initial speed (m/s)
dv(1)=v_I(1)-v_J(1);
a_I(1)=0; a_J(1)=0;                                         % initial acceleration rate (m/s2)
t=1;                                                        % time interval (s)
con_typeI=0; con_typeJ=0;                                   % controller type (0-User Optimal, 1-System Optimal)
%% Game start!
dur=3600;
for i=1:dur
    if s(i)>0
        if s(i)>10 
            [v_I(i+1),X_I(i+1),a_I(i+1)]=h(v_I(i),X_I(i));
            [v_J(i+1),X_J(i+1),a_J(i+1)]=g(v_J(i),X_J(i),a_J(i),dv(i),s(i));
            dv(i+1)=v_I(i+1)-v_J(i+1);
            s(i+1)=X_I(i+1)-X_J(i+1)-0.5*(L_I+L_J);
        else
            [St1_ne,St2_ne,St1_so,St2_so]=f();
        end
    else
        if s(i)<-10
            [v_J(i+1),X_J(i+1),a_J(i+1)]=h(v_J(i),X_J(i));
            [v_I(i+1),X_I(i+1),a_I(i+1)]=g(v_I(i),X_I(i),a_I(i),dv(i),s(i));
            dv(i+1)=v_J(i+1)-v_I(i+1);
            s(i+1)=X_J(i+1)-X_I(i+1)-0.5*(L_I+L_J);
        else

        end    
    end    
end    
%% Car-following process with IDM
function [v_1,X_1,a_1]=g(v_0,X_0,a_0,dv,s)
t=1;                                                        % time interval
a=1.4; b=2; s_0=2; delta=4; T=1.5; v_d=120/3.6;             % parameters of cars (a=0.7; b=2; s_0=4; delta=4; T=2; v_d=85/3.6;for trucks)
    v_1=v_0+a_0*t;
    X_1=X_0+v_0*t+0.5*a_0*t^2;
    s_star=s_0+v_0*T+v_0*dv/(2*sqrt(a*b));
    a_1=a*(1-(v_0/v_d)^(delta)-(s_star/s)^2);
end
%% Keep constant speed driving
function [v_1,X_1,a_1]=h(v_0,X_0)
t=1;
    v_1=v_0;
    X_1=X_0+v_0*t;
    a_1=0;
end
%% Utility optimization function (Find Nash Equilibrium and System Optimization)
function [St1_ne,St2_ne,St1_so,St2_so]= f(dv,vmax,vmin)
t_lc=6;
A11=0;
A12=(w1*w2^2/((w1+w2)^2)*(dv)^2*dv/d0*SVOL)/10^4;
A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT;
A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT;
B11=((0.5*(vm^2-v2^2)/acc)-(0.5*(v2^2-(0.5*v1)^2)/dacc)-(0.5*(v1^2-(0.5*v1)^2)/acc)...
    +0.5*((vmax-v1)+(vm-v1))*(t3-t2)+0.5*(vmax-v1)*(t4-t3))/v1*VOT;
B12=(w1^2*w2/((w1+w2)^2)*(dv)^2*dv/d0*SVOL)/10^4;
B21=((0.5*(vm^2-v2^2)/acc)-(0.5*(v2^2-(0.5*v1)^2)/dacc)-(0.5*(v1^2-(0.5*v1)^2)/acc)...
    +0.5*((vmax-v1)+(vm-v1))*(t3-t2)+0.5*(vmax-v1)*(t4-t3))/v1*VOT;
B22=0;
Ut=[(A11+B11) (A12+B12) (A21+B21) (A22+B22)];
Uso=find (Ut==min(Ut));
if Uso==1
    St1_so=1;St2_so=1;
elseif Uso==2
    St1_so=1;St2_so=2;
elseif Uso==3
    St1_so=2;St2_so=1;
else
    St1_so=2;St2_so=2;
end    
    if (A11<A21) && (A12<A22)
        St1_ne=1;
    elseif (A11>A21) && (A12>A22)
        St1_ne=2;
    else
        syms p;
        p_ans=double(solve((p*B11+(1-p)*B21) == (p*B12+(1-p)*B22),p));
        if p_ans<rand(1,1)
            St1_ne=1;
        else
            St1_ne=2;
        end    
    end    
    if (B11<B12) && (B21<B22)
        St2_ne=1;
    elseif (B11>B12) && (B21>B22)
        St2_ne=2;
    else
        syms q;
        q_ans=double(solve((q*A11+(1-q)*A12) == (q*A21+(1-q)*A22),q));
        if q_ans<rand(1,1)
            St2_ne=1;
        else
            St2_ne=2;
        end    
    end  
end