clear all; close all; clc;
syms x_U x_I
vf_U=119.0; vf_I=116.7; w_U=-16.57; w_I=-16.13; kj_U=121.8; kj_I=124.0;
eqn_U=(vf_U*x_U)==(w_U*(x_U-kj_U)); eqn_I=(vf_I*x_I)==(w_I*(x_I-kj_I));
S_U = solve(eqn_U,x_U,'Real',true); S_U = round(double(S_U),2);
S_I = solve(eqn_I,x_I,'Real',true); S_I = round(double(S_I),2);

S=S_I; kj=kj_I; x_b=(0:0.01:S); x_s=(S+0.01:0.01:kj); vf=vf_I; w=w_I; 
y_b=[]; y_s=[];
for i=0:0.01:kj
    if i<=S
        y_bd=vf*i;
        y_b=[y_b,y_bd];
    else    
        y_sd=w*(i-kj);
        y_s=[y_s,y_sd];
    end        
end    
figure;
plot(x_b,y_b,'color','b','LineWidth',1.5)
hold on
plot(x_b(end), y_b(end), 'o')
plot(x_s,y_s,'color','r','LineWidth',1.5)
xlabel('Density (veh/km)');
ylabel('Flow (veh/hr)');
set(gca,'YDir','normal'); 
set(findall(gcf,'-property','FontSize'),'FontSize',20) 