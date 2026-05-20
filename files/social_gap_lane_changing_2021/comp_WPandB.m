% Plot density contour plots of each lane

%% Data input (Run Once)
% file_WP=xlsread('DetectorData(withoutPL).xlsx');
% warmup_time=150; % delete ticks for warming up
file_WP=xlsread('GEH.xlsx');
save lf_withoutP.mat file_WP
%%
df_SIM=xlsread('flowspeed_sim.xlsx');
%% Plot
% K=(1/100)*ones(10);
filenameL1_B=matfile('lf_baseline.mat');
denLone_B=flipud(filenameL1_B.file_B);
% denLone_WP=conv2(denLone_WP,K,'same');
filenameL1_WP=matfile('lf_withoutP.mat');
denLone_WP=flipud(filenameL1_WP.file_WP);
% denLone_B=conv2(denLone_B,K,'same');

% colorbar limits
denColorbarLimit = [0,100];

% Plot density contours
figure;

% Baseline scenario
subplot(2,2,1);
% imagesc(denLone_B,denColorbarLimit);
contourf(denLone_B);
caxis([0 100])
title('US-101 highway');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal'); 
set(gca, 'Position', [0.10,0.60,0.33,0.30]);
set(gca, 'Xticklabel', [10,20,30,40]);
set(gca, 'Yticklabel', [200,400,600]);

% Game theory model
subplot(2,2,2);
contourf(denLone_WP);
caxis([0 100])
title('Simulation with GTLC model');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal');
set(gca, 'Position', [0.54,0.60,0.33,0.30]);
set(gca, 'Xticklabel', [10,20,30,40]);
set(gca, 'Yticklabel', [200,400,600]);

% Baseline scenario FD
subplot(2,2,3);
df=df_US101;
X=df(:,1)/5;  Y=df(:,2); 
scatter(X,Y)
xlabel('Density (veh/km/lane)')
ylabel('Flow (veh/h/lane)')
xlim([0 20])
ylim([0 3000])
set(gca,'YDir','normal'); 
set(gca, 'Position', [0.11,0.10,0.32,0.30]);

% Game theory model FD
subplot(2,2,4);
X=df_SIM(:,2)./df_SIM(:,1)/5;  Y=df_SIM(:,2); 
scatter(X,Y)
xlabel('Density (veh/km/lane)')
ylabel('Flow (veh/h/lane)')
xlim([0 20])
ylim([0 3000])
set(gca,'YDir','normal'); 
set(gca,'YDir','normal');
set(gca, 'Position', [0.55,0.10,0.32,0.30]);

% Big colourbar on the right
cbh=colorbar;
cbh.TickLabels=num2cell(0:20:100);
set(cbh, 'position', [0.91 0.50 0.02 0.45]);
% Make text on axes bigger
set(findobj(gcf,'type','axes'),'FontSize',18);

% Use different colormap scheme
colormap parula
% Add label to colorbar
ax1 = axes('Position',[0.98 0.25 0.03 0.90],'Visible','off');
axes(ax1)
c= text(.025,0.6,'Speed (km/h)','FontSize',15);
set(c,'Rotation',270);