%% Two players one shot lane-changing game
close all; clear all; clc;
% Parameters input (Player I for Audi A6; Player J for Toyota RAV4)
for k=1:1001   
    for j=1:1000
        L_I=4.932; L_J=4.594;                                       % length (m)
        Wid_I=1.874; Wid_J=1.854;                                   % width (m)
        Wt_I=1725; Wt_J=1528;                                       % curb weight (kg)
        v_max=30; acc=4; dacc=5;                                    % the maximum speed and acceleration (m/s and m/s2)
        X_I(k,1)=0; X_J(k,1)=randi([30 50],1,1);                    % initial position (m)
        d(k,1)=abs(X_J(k,1)-X_I(k,1))-L_I/2-L_J/2;                  % initial horizontal distance (m)
        v_I(k,1)=0; v_J(k,1)=0;                                     % initial speed (m/s)
        a_I=acc*rand(10,1); a_J=0.8*acc*rand(10,1);                 % accleration rate (m/s2)
        t=1;                                                        % time interval
        CASE=1;                                                     % 1 represents high-density; 2 represents low-density
        if CASE == 1
            VOT=25;                                                 % value of time (dollars/hour)
            acc_r=0.5*acc;
            dacc_r=1.2*dacc;
        else
            VOT=10;
            acc_r=1.2*acc;
            dacc_r=0.8*dacc;
        end    
        SVOL=20;                                                    % statistical value of life (dollars)
        % Warm up for 10 sec
        for i=1:t:10
            v_I(k,i+1)=v_I(k,i)+a_I(i)*t;
            v_J(k,i+1)=v_J(k,i)+a_J(i)*t;
            X_I(k,i+1)=X_I(k,i)+v_I(k,i)*t+0.5*a_I(i)*t^2;
            X_J(k,i+1)=X_J(k,i)+v_J(k,i)*t+0.5*a_J(i)*t^2;
            d(k,i+1)=abs(X_I(k,i+1)-X_J(k,i+1))-L_I/2-L_J/2; 
        end    
        % Game!
        [Une,Uso]=f(Wt_I,Wt_J,v_I(k,11),v_J(k,11),v_max,d(k,11),acc_r,dacc_r,VOT,SVOL);
            if Une==1
                st_I(k,j)=0; st_J(k,j)=1;
            elseif Une==2
                st_I(k,j)=0; st_J(k,j)=0;
            elseif Une==3
                st_I(k,j)=1; st_J(k,j)=1;
            else
                st_I(k,j)=1; st_J(k,j)=0;
            end
%         if Uso==1
%             st_I(k,j)=1; st_J(k,j)=0;
%         elseif Uso==2
%             st_I(k,j)=0; st_J(k,j)=0;
%         elseif Uso==3
%             st_I(k,j)=1; st_J(k,j)=1;
%         else
%             st_I(k,j)=0; st_J(k,j)=1;
%         end  
    end
p_I(k)=sum(st_I(k,:))/j; p_J(k)=sum(st_J(k,:))/j;
end
%% Utility optimization function
function [Une,Uso]= f(w1,w2,v1,v2,vmax,d0,acc,dacc,VOT,SVOL)
epsilon=0;                                                         % unknown expanatory variable
d=d0+(v1*(vmax-v1)+0.5*acc*(vmax-v1)^2-v2*(vmax-v1)-0.5*acc*(vmax-v1)^2);
v=abs(v2+acc*(vmax-v1)-v1-acc*(vmax-v1));
A11=0+epsilon;
A12=w1*w2^2/((w1+w2)^2)*(v1-v2)^2*v/d*SVOL/100^2+epsilon;
A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT+epsilon;
A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT+epsilon;
B11=(0.5*(v2-v1)^2/dacc+0.5*(v2-v1)^2/acc+0.5*(vmax-v2)^2/acc+0.5*(vmax-v2)^2/dacc)/v2*VOT+epsilon;
B12=w1^2*w2/((w1+w2)^2)*(v1-v2)^2*v/d*SVOL/100^2+epsilon;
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