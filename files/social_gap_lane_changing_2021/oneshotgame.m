%% Two players one shot lane-changing game
close all; clear all; clc;
% Parameters input (Player I for SUV; Player J for sedan)
L_I=4.932; L_J=4.594;                                       % length (m)
Wt_I=1725; Wt_J=1528;                                       % curb weight (kg)
v_max=30; v_min=10; acc=2.5; dacc=5;                        % the maximum speed and acceleration (m/s and m/s2)
X_I=4.763:0.1:30.763; X_J=0;                                % initial position (m)
v_I=15; v_J=20;                                             % initial speed (m/s)
t=1;                                                        % time interval
type_I=2; type_J=2;                                         % the controller type (1 for human; 2 for AV)
% Game!
VOT=25;                                                     % value of time
for i=1:length(v_J)
    for j=1:length(X_I)
        d(j)=X_I(j)-X_J-L_I/2-L_J/2;                        % initial horizontal distance (m)
        [U_J(j),U_I(j),U_T(j)]=f(Wt_J,Wt_I,v_J,v_I,v_max,v_min,d(j),acc,dacc,VOT,type_J, type_I);
    end
end
%% PLOT (Both human drivers and AVs)
figure
p=plot(d,U_J,'c',d,U_I,'g',d,U_T,'--b');
p(1).LineWidth= 2;p(2).LineWidth= 2; p(3).LineWidth= 2;
hold on;
xlabel('Initial Distance D (m)','FontSize',60)
ylabel('Estimated Cost C ($)','FontSize',60)
set(gca,'FontSize',25);
lgd=legend('The Merging Car Individual Cost','The Though Car Individual Cost','Total Cost','location','bestoutside');
lgd.FontSize=30;
%% Utility optimization function
function [U_1,U_2,U_T]= f(w1,w2,v1,v2,vmax,vmin,d0,acc,dacc,VOT,ty_1,ty_2)
epsilon=0;                                                                  % unknown expanatory variable
thc1=-2.70; thc2=-0.95; thc3=0.67; thc4=1.56; thc5=2.53; wlc=5.69*10^(-8);  % calibrated parameters for the severity function
r_T=1.5;                                                                    % human reaction time 
% TTC_thre=10;
beta=3.2*10^(-4);
if ty_1==1 && ty_2==1
    v2=v2-10/3.6; v1=v1-10/3.6;
    d1=d0^0.85;
    vd1=v1-v2; vd2=v1-v2;
%     if v1-v2 >0
    TTC1=d1/vd1; TTC2=d1/vd2;
%         if TTC1>TTC_thre
%             TTC1=TTC_thre;
%         end
%         if TTC2>TTC_thre
%             TTC2=TTC_thre;
%         end
%     Pc1=exp(-(TTC1^2)/r_T); Pc2=exp(-(TTC2^2)/r_T);    
%     else
%         Pc1=0; Pc2=0;
%     end  
elseif ty_1==1 && ty_2==2
    vd2=v1-v2; 
    v1=v1-10/3.6; d1=d0^0.85;
    vd1=v1-v2;
%     if v1-v2 >0
    TTC1=d1/vd1; TTC2=d0/vd2;
%         if TTC1>TTC_thre
%             TTC1=TTC_thre;
%         end
%         if TTC2>TTC_thre
%             TTC2=TTC_thre;
%         end
%     Pc1=exp(-(TTC1^2)/r_T); Pc2=exp(-(TTC2^2)/r_T);    
%     else
%         Pc1=0; Pc2=0; 
%     end
elseif ty_1==2 && ty_2==1
    vd1=v1-v2; 
    v2=v2-10/3.6; d1=d0^0.85;
    vd2=v1-v2;
%     if v1-v2 >0
    TTC1=d0/vd1; TTC2=d1/vd2;
%         if TTC1>TTC_thre
%             TTC1=TTC_thre;
%         end
%         if TTC2>TTC_thre
%             TTC2=TTC_thre;
%         end
%     Pc1=exp(-(TTC1^2)/r_T); Pc2=exp(-(TTC2^2)/r_T);    
%     else
%         Pc1=0; Pc2=0;
%     end
elseif ty_1==2 && ty_2==2 
    vd1=v1-v2; vd2=v1-v2;
%     if v1-v2 >0
    TTC1=d0/vd1; TTC2=d0/vd2;
%         if TTC1>TTC_thre
%             TTC1=TTC_thre;
%         end
%         if TTC2>TTC_thre
%             TTC2=TTC_thre;
%         end
%     Pc1=exp(-(TTC1^2)/r_T); Pc2=exp(-(TTC2^2)/r_T);    
%     else
%         Pc1=0; Pc2=0;
%     end
end
    dv1=-w2*vd1/(w1+w2); dv2=w1*vd2/(w1+w2);
    WL1=0.5*(w2/w1)^(0.5-1)/(1+(w2/w1)^0.5)*(w1+w2)*dv1^2;
    WL2=0.5*(w1/w2)^(0.5-1)/(1+(w1/w2)^0.5)*(w1+w2)*dv2^2;
    ps11=1/(1+exp(-thc1+wlc*WL1)); ps12=1/(1+exp(-thc2+wlc*WL1))-ps11; ps13=1/(1+exp(-thc3+wlc*WL1))-ps11-ps12;
    ps14=1/(1+exp(-thc4+wlc*WL1))-ps11-ps12-ps13; ps15=1/(1+exp(-thc5+wlc*WL1))-ps11-ps12-ps13-ps14;
    ps16=1-1/(1+exp(-thc5+wlc*WL1));
    ps21=1/(1+exp(-thc1+wlc*WL2)); ps22=1/(1+exp(-thc2+wlc*WL2))-ps21; ps23=1/(1+exp(-thc3+wlc*WL2))-ps21-ps22;
    ps24=1/(1+exp(-thc4+wlc*WL2))-ps21-ps22-ps23; ps25=1/(1+exp(-thc5+wlc*WL2))-ps21-ps22-ps23-ps24;
    ps26=1-1/(1+exp(-thc5+wlc*WL2));
    ps1=[ps11 ps12 ps13 ps14 ps15 ps16]; ps2=[ps21 ps22 ps23 ps24 ps25 ps26];
    MAIS1=find(ps1==max(ps1)); MAIS2=find(ps2==max(ps2));
        if MAIS1==1
            CS1=41051;
        elseif MAIS1==2   
            CS1=396613;
        elseif MAIS1==3  
            CS1=987624;
        elseif MAIS1==4  
            CS1=2432091;
        elseif MAIS1==5
            CS1=5579614;
        elseif MAIS1==6
            CS1=9145998;
        end 
        if MAIS2==1
            CS2=41051;
        elseif MAIS2==2   
            CS2=396613;
        elseif MAIS2==3  
            CS2=987624;
        elseif MAIS2==4  
            CS2=2432091;
        elseif MAIS2==5
            CS2=5579614;
        elseif MAIS2==6
            CS2=9145998;
        end
    Pc1=exp(-(TTC1^2)/r_T); Pc2=exp(-(TTC2^2)/r_T);
    A11=0+epsilon;
    A12=Pc1*CS1*0.4*0.5*beta+epsilon;
    B12=Pc2*CS2*0.6*0.5*beta+epsilon;
    B22=0+epsilon;      
    if ty_1==1 && ty_2==1
        t1=(v2-vmin)/dacc; t2=(vmax-v2)/acc-t1-r_T; t3=(v1-vmin)/acc-t2; t4=(vmax-v1)/dacc;
        vm1=v2+acc*t1; vm2=v2+(t1+r_T)*acc; vm3=v1-acc*t3;
        A21=(0.5*(vmax-v1)^2/acc+r_T*vmax+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        A22=(0.5*(vmax-v1)^2/acc+r_T*vmax+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        B11=((0.5*(vm1-vmin)*t1)+0.5*((vm1-vmin)+(vm2-vmin))*r_T+(vm2-vmin)*t2...
        +0.5*((vmax-vm3)+(vmax-v1))*t3+0.5*((r_T-t3)+(r_T-t3+t4))*(vmax-v1))/v1*VOT/3600*0.4+epsilon;
        B21=((0.5*(vm1-vmin)*t1)+0.5*((vm1-vmin)+(vm2-vmin))*r_T+(vm2-vmin)*t2...
        +0.5*((vmax-vm3)+(vmax-v1))*t3+0.5*((r_T-t3)+(r_T-t3+t4))*(vmax-v1))/v1*VOT/3600*0.4+epsilon;
    elseif ty_1==1 && ty_2==2
        t1=(v2-vmin)/dacc; t2=(v1-vmin)/acc; t3=(vmax-v2)/acc-t2-t1; t4=(vmax-v1)/dacc;
        vm1=v2+acc*t1; vm2=vmax-t3*acc;
        A21=(0.5*(vmax-v1)^2/acc+r_T*vmax+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        A22=(0.5*(vmax-v1)^2/acc+r_T*vmax+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        B11=((0.5*(vm1-vmin)*t1)+(vm1-vmin)*t2+0.5*((vmax-v1)+(vm2-v1))*t3...
        +0.5*(vmax-v1)*t4)/v1*VOT/3600*0.4+epsilon;
        B21=((0.5*(vm1-vmin)*t1)+(vm1-vmin)*t2+0.5*((vmax-v1)+(vm2-v1))*t3...
        +0.5*(vmax-v1)*t4)/v1*VOT/3600*0.4+epsilon;
    elseif ty_1==2 && ty_2==1
        t1=(v2-vmin)/dacc; t2=(vmax-v2)/acc-t1-r_T; t3=(v1-vmin)/acc-t2; t4=(vmax-v1)/dacc;
        vm1=v2+acc*t1; vm2=v2+(t1+r_T)*acc; vm3=v1-acc*t3;
        A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        B11=((0.5*(vm1-vmin)*t1)+0.5*((vm1-vmin)+(vm2-vmin))*r_T+(vm2-vmin)*t2...
        +0.5*((vmax-vm3)+(vmax-v1))*t3+0.5*((r_T-t3)+(r_T-t3+t4))*(vmax-v1))/v1*VOT/3600*0.4+epsilon;
        B21=((0.5*(vm1-vmin)*t1)+0.5*((vm1-vmin)+(vm2-vmin))*r_T+(vm2-vmin)*t2...
        +0.5*((vmax-vm3)+(vmax-v1))*t3+0.5*((r_T-t3)+(r_T-t3+t4))*(vmax-v1))/v1*VOT/3600*0.4+epsilon;
    elseif ty_1==2 && ty_2==2 
        t1=(v2-vmin)/dacc; t2=(v1-vmin)/acc; t3=(vmax-v2)/acc-t2-t1; t4=(vmax-v1)/dacc;
        vm1=v2+acc*t1; vm2=vmax-t3*acc;
        A21=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        A22=(0.5*(vmax-v1)^2/acc+0.5*(vmax-v1)^2/dacc)/v1*VOT/3600*0.6+epsilon;
        B11=((0.5*(vm1-vmin)*t1)+(vm1-vmin)*t2+0.5*((vmax-v1)+(vm2-v1))*t3...
        +0.5*(vmax-v1)*t4)/v1*VOT/3600*0.4+epsilon;
        B21=((0.5*(vm1-vmin)*t1)+(vm1-vmin)*t2+0.5*((vmax-v1)+(vm2-v1))*t3...
        +0.5*(vmax-v1)*t4)/v1*VOT/3600*0.4+epsilon;
    end    
Ut=[(A11+B11) (A12+B12) (A21+B21) (A22+B22)];
Uso=find (Ut==min(Ut));
    if ty_1==1
        if (A11<=A21) && (A12<=A22)                                         % pure strategy
            Un1=1;  
        elseif (A11<=A21) && (A12<=A22)
            Un1=2;     
        else
            Un1=0;                                                          % mixed strategy
            syms p;
            p_ans=double(solve((p*B11+(1-p)*B21) == (p*B12+(1-p)*B22),p));
        end    
    end
    if ty_2==1
        if (B11<=B12) && (B21<=B22)
            Un2=1;  
        elseif (B11>=B12) && (B21>=B22)
            Un2=2;     
        else
            Un2=0;
            syms q;
            q_ans=double(solve((q*A11+(1-q)*A12) == (q*A21+(1-q)*A22),q));
        end    
    end
    if ty_1==1 && ty_2==1
        if Un1==1 && Un2==1
            U_1=A11; U_2=B11; 
        elseif Un1==1 && Un2==2
            U_1=A12; U_2=B12; 
        elseif Un1==2 && Un2==1
            U_1=A21; U_2=B21; 
        elseif Un1==2 && Un2==2
            U_1=A22; U_2=B22; 
        else
            if Un1==0 && Un2==1
                U_1=p_ans*A11+(1-p_ans)*A21; U_2=p_ans*B11+(1-p_ans)*B21;
            elseif Un1==0 && Un2==2
                U_1=p_ans*A12+(1-p_ans)*A22; U_2=p_ans*B12+(1-p_ans)*B22;   
            end
            if Un1==1 && Un2==0
                U_1=q_ans*A11+(1-q_ans)*A12; U_2=q_ans*B11+(1-q_ans)*B12;
            elseif Un1==2 && Un2==0
                U_1=q_ans*A21+(1-q_ans)*A22; U_2=q_ans*B21+(1-q_ans)*B22;   
            end
            if Un1==0 && Un2==0
                U_1=p_ans*q_ans*A11+p_ans*(1-q_ans)*A12+(1-p_ans)*q_ans*A21+(1-p_ans)*(1-q_ans)*A22; 
                U_2=p_ans*q_ans*B11+p_ans*(1-q_ans)*B12+(1-p_ans)*q_ans*B21+(1-p_ans)*(1-q_ans)*B22; 
            end    
        end   
    elseif ty_1==1 && ty_2==2
        if Un1==1 && Uso==1
            U_1=A11; U_2=B11;
        elseif Un1==1 && Uso==2
            U_1=A12; U_2=B12;
        elseif Un1==2 && Uso==3
            U_1=A21; U_2=B21;
        elseif Un1==2 && Uso==4
            U_1=A21; U_2=B21;
        elseif Un1==0
            if Uso==1 || Uso==3
                U_1=p_ans*A11+(1-p_ans)*A21; U_2=p_ans*B11+(1-p_ans)*B21;
            elseif Uso==2 || Uso==4
                U_1=p_ans*A12+(1-p_ans)*A22; U_2=p_ans*B12+(1-p_ans)*B22;
            end    
        end      
    elseif ty_1==2 && ty_2==1
        if Uso==1 && Un2==1
            U_1=A11; U_2=B11;
        elseif Uso==2 && Un2==2
            U_1=A12; U_2=B12;
        elseif Uso==3 && Un2==1
            U_1=A21; U_2=B21;
        elseif Uso==4 && Un2==2
            U_1=A22; U_2=B22;
        elseif Un2==0
            if Uso==1 || Uso==2
                U_1=q_ans*A11+(1-q_ans)*A12; U_2=q_ans*B11+(1-q_ans)*B12;
            elseif Uso==3 || Uso==4
                U_1=q_ans*A21+(1-q_ans)*A22; U_2=q_ans*B21+(1-q_ans)*B22;
            end    
        end    
    elseif ty_1==2 && ty_2==2
        if Uso==1
            U_1=A11; U_2=B11;
        elseif Uso==2
            U_1=A12; U_2=B12;
        elseif Uso==3
            U_1=A21; U_2=B21;
        elseif Uso==4
            U_1=A22; U_2=B22;
        end    
    end
    U_T=U_1+U_2;
end