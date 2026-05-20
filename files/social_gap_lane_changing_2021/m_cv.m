%% Two players one shot lane-changing game (changing merging car speed)
close all; clear all; clc;
% Parameters input (Player I for Audi A6; Player J for Toyota RAV4)
L_I=4.932; L_J=4.594;                                       % length (m)
Wt_I=1725; Wt_J=1528;                                       % curb weight (kg)
v_max=30; acc=2.5; dacc=5;                                  % the maximum speed and acceleration (m/s and m/s2)
v_I=15; v_J=16:20;                                          % initial speed (m/s)
X_I=repmat(5:0.1:20,length(v_J),1); X_J=0;                  % initial position (m)
t=1;                                                        % time interval   
% Game!
VOT_I=25;VOT_J=25; SVOL_I=40; SVOL_J=40;                    % value of time & statistical value of life
for i=1:length(v_J)
    for j=1:length(X_I(i,:))
        d(j)=X_I(i,j)-X_J-L_I/2-L_J/2;                      % initial horizontal distance (m)
        [Uso(i,j),Une(i,j),U(i,j),Uc(i,j)]=f(Wt_J,Wt_I,v_J(i),v_I,v_max,d(j),acc,dacc,VOT_J,VOT_I,SVOL_J,SVOL_I);
    end
end
%% PLOT
for i=1:length(v_J)
    hold on
    plot(X_I(i,1:length(X_I)),U(i,1:length(X_I)),'x');
end
title('Payoffs based on Nash Equilibrium','FontSize',40)
xlabel('Initial Location X(A) (m)','FontSize',20)
ylabel('Merging car utility C(B) ($)','FontSize',20)
set(gca,'FontSize',18);
lgd=legend('v(B)=16 m/s','v(B)=17 m/s','v(B)=18 m/s','v(B)=19 m/s','v(B)=20 m/s','location','bestoutside');
lgd.FontSize=20;
%% Utility optimization function
function [Uso,Une,U,Uc]= f(w1,w2,v1,v2,vmax,d0,acc,dacc,VOT_1,VOT_2,SVOL_1,SVOL_2)
epsilon=0;                                                  % unknown expanatory variable
v=v1-v2;
t1=(v2-v1/2)/dacc; t2=t1+0.5*v1/acc; t3=(vmax-v2)/acc; t4=t3+(vmax-v1)/dacc;
vm=v2+acc*t2;
A11=0+epsilon;
A12=(w1*w2^2/((w1+w2)^2)*(v1-v2)^2*v/d0*SVOL_1)/10^4+epsilon;
A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT_1+epsilon;
A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT_1+epsilon;
B11=((0.5*(vm^2-v2^2)/acc)-(0.5*(v2^2-(0.5*v1)^2)/dacc)-(0.5*(v1^2-(0.5*v1)^2)/acc)...
    +0.5*((vmax-v1)+(vm-v1))*(t3-t2)+0.5*(vmax-v1)*(t4-t3))/v1*VOT_2+epsilon;
B12=(w1^2*w2/((w1+w2)^2)*(v1-v2)^2*v/d0*SVOL_2)/10^4+epsilon;
B21=((0.5*(vm^2-v2^2)/acc)-(0.5*(v2^2-(0.5*v1)^2)/dacc)-(0.5*(v1^2-(0.5*v1)^2)/acc)...
    +0.5*((vmax-v1)+(vm-v1))*(t3-t2)+0.5*(vmax-v1)*(t4-t3))/v1*VOT_2+epsilon;
B22=0+epsilon;
Ut=[(A11+B11) (A12+B12) (A21+B21) (A22+B22)];
Uso=find (Ut==min(Ut));
    if (A11<=A21) && (A12<=A22)
        St_1=1;
    elseif (A11>=A21) && (A12>=A22)
        St_1=2;
    else
        syms p;
        p_ans=double(solve((p*B11+(1-p)*B21) == (p*B12+(1-p)*B22),p));
            if rand(1,1)<=p_ans
                St_1=1;
            else
                St_1=2; 
            end
    end    
    if (B11<=B12) && (B21<=B22)
        St_2=1;
    elseif (B11>=B12) && (B21>=B22)
        St_2=2;
    else
        syms q;
        q_ans= solve((q*A11+(1-q)*A12) == (q*A21+(1-q)*A22),q);
            if rand(1,1)<=q_ans
                St_2=1;
            else
                St_2=2; 
            end 
    end
    if (St_1==1) && (St_2==1)
        Une=1;
        U=A11;
    elseif (St_1==1) && (St_2==2) 
        Une=2;
        U=A12;
    elseif (St_1==2) && (St_2==1) 
        Une=3;
        U=A21;
    else
        Une=4;
        U=A22;
    end    
    if Uso==1
        Uc=A11;
    elseif Uso==2
        Uc=A12;
    elseif Uso==3
        Uc=A21;
    else
        Uc=A22;
    end    
end