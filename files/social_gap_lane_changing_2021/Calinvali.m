%% Model calibration (GT-based LC model)
rng('default')
clear all; close all; clc;
%beta_initial=[-0.00724158265742512,-0.00349865835642015,-0.00156364677332484,34.5735829026173,1.01652228138027];
beta_initial=[0,0,0,0,1.5];
beta_lb = [-Inf,-Inf,-Inf,30,0.5];
beta_ub = [Inf,Inf,Inf,40,2.0];
parameters_US101=lsqnonlin(@sol_cali_US101,beta_initial,beta_lb,beta_ub);
parameters_I80=lsqnonlin(@sol_cali_I80,beta_initial,beta_lb,beta_ub);
%% Model calibration (Gipps LC model)
rng('default')
alpha_initial=[1,0];
alpha_lb = [0,0];
alpha_ub = [Inf,Inf];
para_US101=lsqnonlin(@sol_cali2_US101,alpha_initial,alpha_lb,alpha_ub);
para_I80=lsqnonlin(@sol_cali2_I80,alpha_initial,alpha_lb,alpha_ub);
%% Model validation (GT-based LC model)
rng('default') 

[outcomes_US101_LC,outcomes_US101_NLC,outcomes_US101_Y,outcomes_US101_YY]=sol_valid_US101(parameters_US101); % US101
[outcomes_I80_LC,outcomes_I80_NLC,outcomes_I80_Y,outcomes_I80_YY]=sol_valid_I80(parameters_I80);             % I80
TP_US101=sum(outcomes_US101_LC); FN_US101=length(outcomes_US101_LC)-sum(outcomes_US101_LC);
FP_US101=sum(outcomes_US101_NLC); TN_US101=length(outcomes_US101_NLC)-sum(outcomes_US101_NLC);
TP_I80=sum(outcomes_I80_LC); FN_I80=length(outcomes_I80_LC)-sum(outcomes_I80_LC);
FP_I80=sum(outcomes_I80_NLC);TN_I80=length(outcomes_I80_NLC)-sum(outcomes_I80_NLC);
US101_GT=[TP_US101,FN_US101;FP_US101,TN_US101];
I80_GT=[TP_I80,FN_I80;FP_I80,TN_I80];
%load US101_GT.mat US101_GT
%load I80_GT.mat I80_GT
%% (continued)
load YNY3.mat YNY3
load YNY6.mat YNY6
load YNYY3.mat YNYY3
load YNYY6.mat YNYY6
outcomes_US101=[outcomes_US101_Y,YNY3;outcomes_US101_YY,YNYY3];
outcomes_I80=[outcomes_I80_Y,YNY6;outcomes_I80_YY,YNYY6];
TP_US101=sum((outcomes_US101(:,1)==1 & outcomes_US101(:,2)==1)); 
FN_US101=sum((outcomes_US101(:,1)==0 & outcomes_US101(:,2)==1));
FP_US101=sum((outcomes_US101(:,1)==1 & outcomes_US101(:,2)==0));
TN_US101=sum((outcomes_US101(:,1)==0 & outcomes_US101(:,2)==0));
TP_I80=sum((outcomes_I80(:,1)==1 & outcomes_I80(:,2)==1)); 
FN_I80=sum((outcomes_I80(:,1)==0 & outcomes_I80(:,2)==1));
FP_I80=sum((outcomes_I80(:,1)==1 & outcomes_I80(:,2)==0));
TN_I80=sum((outcomes_I80(:,1)==0 & outcomes_I80(:,2)==0));
US101_GT_Y=[TP_US101,FN_US101;TN_US101,FP_US101];
I80_GT_Y=[TP_I80,FN_I80;TN_I80,FP_I80];
%load US101_GT_Y.mat US101_GT_Y
%load I80_GT_Y.mat I80_GT_Y
%% Model validation (Gipps LC model)
[outcomes_US101_LC,outcomes_US101_NLC]=sol_valid2_US101(para_US101); % US101
[outcomes_I80_LC,outcomes_I80_NLC]=sol_valid2_I80(para_I80); % I80
TP_US101=sum(outcomes_US101_LC); FN_US101=length(outcomes_US101_LC)-sum(outcomes_US101_LC);
FP_US101=sum(outcomes_US101_NLC); TN_US101=length(outcomes_US101_NLC)-sum(outcomes_US101_NLC);
TP_I80=sum(outcomes_I80_LC); FN_I80=length(outcomes_I80_LC)-sum(outcomes_I80_LC);
FP_I80=sum(outcomes_I80_NLC);TN_I80=length(outcomes_I80_NLC)-sum(outcomes_I80_NLC);
US101_gipps=[TP_US101,FN_US101;TN_US101,FP_US101];
I80_gipps=[TP_I80,FN_I80;TN_I80,FP_I80];

%% Calibration with 2/3 datasets (US101)
% Game theory based LC
function [opt]=sol_cali_US101(beta)
    load game_D1.mat game_D1
    load game_D2.mat game_D2
    load game_N1.mat game_N1
    load game_N2.mat game_N2
    load YNY1.mat YNY1
    load YNY2.mat YNY2
    load YNYY1.mat YNYY1
    load YNYY2.mat YNYY2
    
    TrueLCY=[YNY1;YNY2];
    TrueNLCY=[YNYY1;YNYY2];
        
    % Lane-changing scenarios
    Nash_cali_D1=[]; Nash_cali_D2=[]; Nash_cali_Y1=[]; Nash_cali_Y2=[];
    for i =1:length(game_D1)
        v1=game_D1(i,8);
        v2=game_D1(i,9);
        v0=game_D1(i,10);
        d_mt=game_D1(i,11);
        d_ml=game_D1(i,12);
        a_m=game_D1(i,17);
        a_t=game_D1(i,18);
        %WD1_1=game_D1(i,15);
        %WD1_2=game_D1(i,16);
        [pLC_D1,qLC_D1]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_D1=[Nash_cali_D1;pLC_D1];
        Nash_cali_Y1=[Nash_cali_Y1;qLC_D1];
    end
        
    for j =1:length(game_D2)
        v1=game_D2(j,8);
        v2=game_D2(j,9);
        v0=game_D2(j,10);
        d_mt=game_D2(j,11);
        d_ml=game_D2(j,12);
        a_m=game_D2(j,17);
        a_t=game_D2(j,18);
        %WD2_1=game_D2(j,15);
        %WD2_2=game_D2(j,16);
        [pLC_D2,qLC_D2]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_D2=[Nash_cali_D2;pLC_D2];
        Nash_cali_Y2=[Nash_cali_Y2;qLC_D2];
    end
     
    % Non-changing scenarios
    Nash_cali_N1=[]; Nash_cali_N2=[]; Nash_cali_YY1=[]; Nash_cali_YY2=[];
    for i =1:length(game_N1)
        v1=game_N1(i,8);
        v2=game_N1(i,9);
        v0=game_N1(i,10);
        d_mt=game_N1(i,11);
        d_ml=game_N1(i,12);
        a_m=game_N1(i,17);
        a_t=game_N1(i,18);
        %WN1_1=game_N1(i,15);
        %WN1_2=game_N1(i,16);
        [pLC_N1,qLC_N1]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_N1=[Nash_cali_N1;pLC_N1];
        Nash_cali_YY1=[Nash_cali_YY1;qLC_N1];
    end
        
    for j =1:length(game_N2)
        v1=game_N2(j,8);
        v2=game_N2(j,9);
        v0=game_N2(j,10);
        d_mt=game_N2(j,11);
        d_ml=game_N2(j,12);
        a_m=game_N2(j,17);
        a_t=game_N2(j,18);
        %WN2_1=game_N2(j,15);
        %WN2_2=game_N2(j,16);
        [pLC_N2,qLC_N2]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_N2=[Nash_cali_N2;pLC_N2];
        Nash_cali_YY2=[Nash_cali_YY2;qLC_N2];
    end
    
    Nash_cali_LC=[Nash_cali_D1;Nash_cali_D2];
    Nash_cali_NLC=[Nash_cali_N1;Nash_cali_N2];
    
    Nash_cali_LCY=[Nash_cali_Y1;Nash_cali_Y2];
    Nash_cali_NLCY=[Nash_cali_YY1;Nash_cali_YY2];

    opt_LC=(Nash_cali_LC-1);
    opt_NLC=(Nash_cali_NLC);
    opt_M=[opt_LC;opt_NLC];
    
    opt_LCY=(Nash_cali_LCY-TrueLCY);
    opt_NLCY=(Nash_cali_NLCY-TrueNLCY);
    opt_L=[opt_LCY;opt_NLCY];

    opt=[opt_M;opt_L];
end

% Gipps based LC
function [opt]=sol_cali2_US101(alpha)
    load game_D1.mat game_D1
    load game_D2.mat game_D2
    load game_N1.mat game_N1
    load game_N2.mat game_N2
    
    pd_theta = makedist('Normal','mu',alpha(1),'sigma',alpha(2));
    LC_D1=[];LC_D2=[];LC_N1=[];LC_N2=[];
    theta_1=random(truncate(pd_theta,0,2*alpha(1)),length(game_D1));
    theta_2=random(truncate(pd_theta,0,2*alpha(1)),length(game_D2));
    theta_N1=random(truncate(pd_theta,0,2*alpha(1)),length(game_N1));
    theta_N2=random(truncate(pd_theta,0,2*alpha(1)),length(game_N2));
    
    for i =1:length(game_D1)
        v1=game_D1(i,12);
        v2=game_D1(i,13);
        d0=game_D1(i,11);
        d1=game_D1(i,14);
        [lc_one]=Gipps(v1,v2,d0,d1,theta_1(i));
        LC_D1=[LC_D1;lc_one];
    end
    
    for j =1:length(game_D2)
        v1=game_D2(j,12);
        v2=game_D2(j,13);
        d0=game_D2(j,11);
        d1=game_D2(j,14);
        [lc_two]=Gipps(v1,v2,d0,d1,theta_2(j));
        LC_D2=[LC_D2;lc_two];
    end
    
    for i =1:length(game_N1)
        v1=game_N1(i,12);
        v2=game_N1(i,13);
        d0=game_N1(i,11);
        d1=game_N1(i,14);
        [lc_three]=Gipps(v1,v2,d0,d1,theta_N1(i));
        LC_N1=[LC_N1;lc_three];
    end
    
    for j =1:length(game_N2)
        v1=game_N2(j,12);
        v2=game_N2(j,13);
        d0=game_N2(j,11);
        d1=game_N2(j,14);
        [lc_four]=Gipps(v1,v2,d0,d1,theta_N2(j));
        LC_N2=[LC_N2;lc_four];
    end
    
    Gipps_cali_LC=[LC_D1;LC_D2];
    Gipps_cali_NLC=[LC_N1;LC_N2];
    
    opt_LC=(Gipps_cali_LC-1);
    opt_NLC=(Gipps_cali_NLC);
    opt=[opt_LC;opt_NLC];
end
%% Calibration with 2/3 datasets (I80)
% Game theory based LC
function [opt]=sol_cali_I80(beta)
    load game_D4.mat game_D4
    load game_D5.mat game_D5
    load game_N4.mat game_N4
    load game_N5.mat game_N5
    load YNY4.mat YNY4
    load YNY5.mat YNY5
    load YNYY4.mat YNYY4
    load YNYY5.mat YNYY5
    
    TrueLCY=[YNY4;YNY5];
    TrueNLCY=[YNYY4;YNYY5];
    
    % Lane-changing scenarios
    Nash_cali_D4=[]; Nash_cali_D5=[]; Nash_cali_Y4=[]; Nash_cali_Y5=[];
    
    for i =1:length(game_D4)
        v1=game_D4(i,8);
        v2=game_D4(i,9);
        v0=game_D4(i,10);
        d_mt=game_D4(i,11);
        d_ml=game_D4(i,12);
        a_m=game_D4(i,17);
        a_t=game_D4(i,18);
        %WD4_1=game_D4(i,15);
        %WD4_2=game_D4(i,16);
        [pLC_D4,qLC_D4]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_D4=[Nash_cali_D4;pLC_D4];
        Nash_cali_Y4=[Nash_cali_Y4;qLC_D4];
    end
    
    for j =1:length(game_D5)
        v1=game_D5(j,8);
        v2=game_D5(j,9);
        v0=game_D5(j,10);
        d_mt=game_D5(j,11);
        d_ml=game_D5(j,12);
        a_m=game_D5(j,17);
        a_t=game_D5(j,18);
        %WD5_1=game_D5(j,15);
        %WD5_2=game_D5(j,16);
        [pLC_D5,qLC_D5]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_D5=[Nash_cali_D5;pLC_D5];
        Nash_cali_Y5=[Nash_cali_Y5;qLC_D5];
    end
   
    % Non-changing scenarios
    Nash_cali_N4=[]; Nash_cali_N5=[]; Nash_cali_YY4=[]; Nash_cali_YY5=[]; 
        
    for i =1:length(game_N4)
        v1=game_N4(i,8);
        v2=game_N4(i,9);
        v0=game_N4(i,10);
        d_mt=game_N4(i,11);
        d_ml=game_N4(i,12);
        a_m=game_N4(i,17);
        a_t=game_N4(i,18);
        %WN4_1=game_N4(i,15);
        %WN4_2=game_N4(i,16);
        [pLC_N4,qLC_N4]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_N4=[Nash_cali_N4;pLC_N4];
        Nash_cali_YY4=[Nash_cali_YY4;qLC_N4];
    end

    for j =1:length(game_N5)
        v1=game_N5(j,8);
        v2=game_N5(j,9);
        v0=game_N5(j,10);
        d_mt=game_N5(j,11);
        d_ml=game_N5(j,12);
        a_m=game_N5(j,17);
        a_t=game_N5(j,18);
        %WN5_1=game_N5(j,15);
        %WN5_2=game_N5(j,16);
        [pLC_N5,qLC_N5]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        Nash_cali_N5=[Nash_cali_N5;pLC_N5];
        Nash_cali_YY5=[Nash_cali_YY5;qLC_N5];
    end    
    
    Nash_cali_LC=[Nash_cali_D4;Nash_cali_D5];
    Nash_cali_NLC=[Nash_cali_N4;Nash_cali_N5];
    
    Nash_cali_LCY=[Nash_cali_Y4;Nash_cali_Y5];
    Nash_cali_NLCY=[Nash_cali_YY4;Nash_cali_YY5];
    
    opt_LC=(Nash_cali_LC-1);
    opt_NLC=(Nash_cali_NLC);
    opt_M=[opt_LC;opt_NLC];
    
    opt_LCY=(Nash_cali_LCY-TrueLCY);
    opt_NLCY=(Nash_cali_NLCY-TrueNLCY);
    opt_L=[opt_LCY;opt_NLCY];
    
    opt=[opt_M;opt_L];
end

% Gipps based LC
function [opt]=sol_cali2_I80(alpha)
    load game_D4.mat game_D4
    load game_D5.mat game_D5
    load game_N4.mat game_N4
    load game_N5.mat game_N5
    
    pd_theta = makedist('Normal','mu',alpha(1),'sigma',alpha(2));
    LC_D4=[];LC_D5=[];LC_N4=[];LC_N5=[];
    theta_4=random(truncate(pd_theta,0,2*alpha(1)),length(game_D4));
    theta_5=random(truncate(pd_theta,0,2*alpha(1)),length(game_D5));
    theta_N4=random(truncate(pd_theta,0,2*alpha(1)),length(game_N4));
    theta_N5=random(truncate(pd_theta,0,2*alpha(1)),length(game_N5));
    
    for i =1:length(game_D4)
        v1=game_D4(i,12);
        v2=game_D4(i,13);
        d0=game_D4(i,11);
        d1=game_D4(i,14);
        [lc_one]=Gipps(v1,v2,d0,d1,theta_4(i));
        LC_D4=[LC_D4;lc_one];
    end
    
    for j =1:length(game_D5)
        v1=game_D5(j,12);
        v2=game_D5(j,13);
        d0=game_D5(j,11);
        d1=game_D5(j,14);
        [lc_two]=Gipps(v1,v2,d0,d1,theta_5(j));
        LC_D5=[LC_D5;lc_two];
    end
    
    for i =1:length(game_N4)
        v1=game_N4(i,12);
        v2=game_N4(i,13);
        d0=game_N4(i,11);
        d1=game_N4(i,14);
        [lc_three]=Gipps(v1,v2,d0,d1,theta_N4(i));
        LC_N4=[LC_N4;lc_three];
    end
    
    for j =1:length(game_N5)
        v1=game_N5(j,12);
        v2=game_N5(j,13);
        d0=game_N5(j,11);
        d1=game_N5(j,14);
        [lc_four]=Gipps(v1,v2,d0,d1,theta_N5(j));
        LC_N5=[LC_N5;lc_four];
    end
    
    Gipps_cali_LC=[LC_D4;LC_D5];
    Gipps_cali_NLC=[LC_N4;LC_N5];
    
    opt_LC=(Gipps_cali_LC-1)*100;
    opt_NLC=(Gipps_cali_NLC);
    opt=[opt_LC;opt_NLC];
end
%% Validation with 1/3 datasets (US101)
% Game theory based LC
function [Nash_valid_LC,Nash_valid_NLC,Nash_valid_Y,Nash_valid_YY]=sol_valid_US101(beta)
    load game_D3.mat game_D3
    load game_N3.mat game_N3
      
    rm_p = rand(1,1);
    rm_q = rand(1,1);
    
    Nash_valid_LC=[]; Nash_valid_NLC=[]; Nash_valid_Y=[]; Nash_valid_YY=[];    
    for i =1:length(game_D3)
        v1=game_D3(i,8);
        v2=game_D3(i,9);
        v0=game_D3(i,10);
        d_mt=game_D3(i,11);
        d_ml=game_D3(i,12);
        a_m=game_D3(i,17);
        a_t=game_D3(i,18);
        %WD3_1=game_D3(i,15);
        %WD3_2=game_D3(i,16);
        [pLC_D3,qLC_D3]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        if rm_p<pLC_D3
            LC=1;
        else
            LC=0;
        end
        if rm_q<qLC_D3
            NY=1;
        else
            NY=0;
        end 
        Nash_valid_LC=[Nash_valid_LC;LC];
        Nash_valid_Y=[Nash_valid_Y;NY];
    end
    
    for j =1:length(game_N3)
        v1=game_N3(j,8);
        v2=game_N3(j,9);
        v0=game_N3(j,10);
        d_mt=game_N3(j,11);
        d_ml=game_N3(j,12);
        a_m=game_N3(j,17);
        a_t=game_N3(j,18);
        %WN3_1=game_N3(j,15);
        %WN3_2=game_N3(j,16);
        [pLC_N3,qLC_N3]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        if rm_p<pLC_N3
            LC=1;
        else
            LC=0;
        end
        if rm_q<qLC_N3
            NY=1;
        else
            NY=0;
        end 
        Nash_valid_NLC=[Nash_valid_NLC;LC];
        Nash_valid_YY=[Nash_valid_YY;NY];
    end    
end

% Gipps based LC
function [Gipps_valid_LC,Gipps_valid_NLC]=sol_valid2_US101(alpha)
    load game_D3.mat game_D3
    load game_N3.mat game_N3
    
    pd_theta = makedist('Normal','mu',alpha(1),'sigma',alpha(2));
    Gipps_valid_LC=[]; Gipps_valid_NLC=[];
    theta_3=random(truncate(pd_theta,0,2*alpha(1)),length(game_D3));
    theta_N3=random(truncate(pd_theta,0,2*alpha(1)),length(game_N3));
    
    for i =1:length(game_D3)
        v1=game_D3(i,12);
        v2=game_D3(i,13);
        d0=game_D3(i,11);
        d1=game_D3(i,14);
        [lc_one]=Gipps(v1,v2,d0,d1,theta_3(i));
        Gipps_valid_LC=[Gipps_valid_LC;lc_one];
    end
    
    for i =1:length(game_N3)
        v1=game_N3(i,12);
        v2=game_N3(i,13);
        d0=game_N3(i,11);
        d1=game_N3(i,14);
        [lc_two]=Gipps(v1,v2,d0,d1,theta_N3(i));
        Gipps_valid_NLC=[Gipps_valid_NLC;lc_two];
    end
end
%% Validation with 1/3 datasets (I80)
% Game theory based LC
function [Nash_valid_LC,Nash_valid_NLC,Nash_valid_Y,Nash_valid_YY]=sol_valid_I80(beta)
    load game_D6.mat game_D6
    load game_N6.mat game_N6
    
    rm_p = rand(1,1);
    rm_q = rand(1,1);
    
    Nash_valid_LC=[]; Nash_valid_NLC=[]; Nash_valid_Y=[]; Nash_valid_YY=[];
    
    for i =1:length(game_D6)
        v1=game_D6(i,8);
        v2=game_D6(i,9);
        v0=game_D6(i,10);
        d_mt=game_D6(i,11);
        d_ml=game_D6(i,12);
        a_m=game_D6(i,17);
        a_t=game_D6(i,18);
        %WD6_1=game_D6(i,15);
        %WD6_2=game_D6(i,16);
        [pLC_D6,qLC_D6]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        if rm_p<pLC_D6
            LC=1;
        else
            LC=0;
        end
        if rm_q<qLC_D6
            NY=1;
        else
            NY=0;
        end 
        Nash_valid_LC=[Nash_valid_LC;LC];
        Nash_valid_Y=[Nash_valid_Y;NY];
    end
    
    for j =1:length(game_N6)
        v1=game_N6(j,8);
        v2=game_N6(j,9);
        v0=game_N6(j,10);
        d_mt=game_N6(j,11);
        d_ml=game_N6(j,12);
        a_m=game_N6(j,17);
        a_t=game_N6(j,18);
        %WN6_1=game_N6(j,15);
        %WN6_2=game_N6(j,16);
        [pLC_N6,qLC_N6]=Nash(beta,v1,v2,v0,d_mt,d_ml,a_m,a_t);
        if rm_p<pLC_N6
            LC=1;
        else
            LC=0;
        end
        if rm_q<qLC_N6
            NY=1;
        else
            NY=0;
        end 
        Nash_valid_NLC=[Nash_valid_NLC;LC];
        Nash_valid_YY=[Nash_valid_YY;NY];
    end    
end

% Gipps based LC
function [Gipps_valid_LC,Gipps_valid_NLC]=sol_valid2_I80(alpha)
    load game_D6.mat game_D6
    load game_N6.mat game_N6
    
    pd_theta = makedist('Normal','mu',alpha(1),'sigma',alpha(2));
    Gipps_valid_LC=[]; Gipps_valid_NLC=[];
    theta_6=random(truncate(pd_theta,0,2*alpha(1)),length(game_D6));
    theta_N6=random(truncate(pd_theta,0,2*alpha(1)),length(game_N6));
    
    for i =1:length(game_D6)
        v1=game_D6(i,11);
        v2=game_D6(i,12);
        d0=game_D6(i,11);
        d1=game_D6(i,14);
        [lc_one]=Gipps(v1,v2,d0,d1,theta_6(i));
        Gipps_valid_LC=[Gipps_valid_LC;lc_one];
    end
    
    for i =1:length(game_N6)
        v1=game_N6(i,11);
        v2=game_N6(i,12);
        d0=game_N6(i,11);
        d1=game_N6(i,14);
        [lc_two]=Gipps(v1,v2,d0,d1,theta_N6(i));
        Gipps_valid_NLC=[Gipps_valid_NLC;lc_two];
    end
end
%% Gipps model
function LCornot=Gipps(v_sub,v_lag,d,gap,theta)
    b=-3;
    T=0.1;
    a_1=2*(d-v_sub*T)/(T^2);
    a_2=2*(gap-v_lag*T)/(T^2);
    a_n=(2-(d/10/v_sub))*b*theta;
    if (a_1>b) & (a_2>b) & (a_1>a_n)
        LCornot=1;
    else
        LCornot=0;
    end
end
%% Nash Equilibrium
function [p_NE,q_NE] = Nash(beta,v1,v2,v0,d_mt,d_ml,a1,a2)
    % calibrated parameters for the severity function
    %thc3=0.67; wlc=5.69*10^(-8); 
    %dv1=-w2*(v1-v2)/(w1+w2); dv2=w1*(v1-v2)/(w1+w2);
    %WL1=0.5*(w2/w1)^(-0.8+1)/(1+(w2/w1)^(-0.8))*(w1+w2)*dv1^2;
    %WL2=0.5*(w1/w2)^(-0.8+1)/(1+(w1/w2)^(-0.8))*(w1+w2)*dv2^2;
    VOT=15/3600;
    % Probability of getting serious injured (3+)
    %ps1=1-1/(1+exp(-thc3+wlc*WL1));
    %ps2=1-1/(1+exp(-thc3+wlc*WL2));
    dv_ml=v0-v1;
    % Maximum speed limit
    v1_m = 1.45*v1; % m/s2
    %v4_t = 1.20*v2; % m/s2
    % Minimum speed limit
    v2_m = 0.74*v1; % m/s2
    v3_t = 0.83*v2; % m/s2
    % Value of time
    % VOT=14.09/3600; % dollars per second
    % Desired average acceleration and deceleration
    acc_m=0.55; dacc_m=-0.51; acc_t=0.23; dacc_t=-0.77;
    % Fatality rate (0.6% in 2005)
    ps=0.006;
    
    d1=0.5*(v1_m-v1).^2*(1/acc_m); d2=0.5*(v1-v2_m).^2*(-1/dacc_m);
    d3=0.5*(v2-v3_t).^2*(-1/dacc_t+1/acc_t);
    
%     p_macc=1/(1+exp(-(1.0442-0.0378*d_ml+0.0427*d_mt-0.7225*dv_ml)));
%     p_mkeep=1/(1+exp(-(-1.5501-0.0606*d_ml+0.0820*d_mt-1.3624*dv_ml)))-p_macc;
%     p_mdec=1-p_macc-p_mkeep;
%     if p_mdec>0.4 && p_macc<0.1
%         td1=(d1+d2)/v1;
%         C21_M = VOT*td1+beta(2);
%         C22_M = VOT*td1+beta(2);
%     elseif p_macc>0.4
%         td1=d1/v1;
%         C21_M = VOT*td1+beta(1);
%         C22_M = VOT*td1+beta(1);
%     else
%         C21_M = 0;
%         C22_M = 0;
%     end    
    p_macc=1/(1+exp(-(-0.8057-0.0684*d_ml+0.0557*d_mt-1.2616*dv_ml)));
    if p_macc>0.6
        td1=d1/v1;
        C21_M = VOT*td1+beta(1);
        C22_M = VOT*td1+beta(1);
    else
        td1=(d1+d2)/v1;
        C21_M = VOT*td1+beta(2);
        C22_M = VOT*td1+beta(2);
    end    
    td2=d3/v2;

    dv=v2-v1;
    da=a2-a1;
    TTC_11=calTTC(dv,da,d_mt);
    TTC_12=calTTC(dv,da,d_mt+d3);
    
    R=beta(5);
    C11_M = VOT*exp(-(TTC_11.^2/(2*R.^2)))*ps*beta(4)*(365*24*3600);
    C12_M = VOT*exp(-(TTC_12.^2/(2*R.^2)))*ps*beta(4)*(365*24*3600);
    C11_T = VOT*exp(-(TTC_11.^2/(2*R.^2)))*ps*beta(4)*(365*24*3600);
    C12_T = VOT*td2 + beta(3) + VOT*exp(-(TTC_12.^2/(2*R.^2)))*ps*beta(4)*(365*24*3600);
    C21_T = 0;
    C22_T = VOT*td2 + beta(3);
    
     % Pure Strategy for the merging vehicle
        if (C11_M < C21_M) & (C12_M < C22_M)
            p_NE = 1.0;
        elseif (C11_M > C21_M) & (C12_M > C22_M)
            p_NE = 0.0;
     % Mixed Strategy
        else
            p_NE = (C22_T - C21_T) / (C22_T - C21_T + C11_T - C12_T);
            p_NE = PrLim(p_NE); 
            if isnan(p_NE)
    % Degenerate Cases 
                p_NE = 0.5;
            end       
        end
    
    % Pure Strategy for the lag vehicle
        if (C11_T < C12_T) & (C21_T < C22_T)
            q_NE = 1.0;
        elseif (C11_T > C12_T) & (C21_T > C22_T)
            q_NE = 0.0;
    % Mixed Strategy
        else
            q_NE = (C22_M - C12_M) / (C22_M - C12_M + C11_M - C21_M);
            q_NE = PrLim(q_NE);
            if isnan(q_NE)
    % Degenerate Cases 
                q_NE = 0.5;
            end  
        end
end
%% Probability limits
function P=PrLim(P)
    if P<0.0
        P=0.0;
    elseif P>1.0
        P=1.0;
    end
end
%% TTC limits
function TTC=calTTC(dv,da,d)
    TTC=0;
    if (da~=0) && (dv^2+2*d*da)>=0
        t1=(-dv-sqrt(dv^2+2*d*da))/da;
        t2=(-dv+sqrt(dv^2+2*d*da))/da;
        if t1>0 && t2>0
            if t1>=t2
                TTC=t2;
            else
                TTC=t1;
            end
        elseif t1>0 && t2<=0
            TTC=t1;
        elseif t2>0 && t1<=0
            TTC=t2;
        end
    elseif dv>0 && (dv^2+2*d*da)>=0
        TTC=d/dv;
    end
    if TTC==0
        TTC=Inf;
    end    
    TTC_thres=5;
    if TTC<=TTC_thres
        TTC=TTC_thres;
    end
end