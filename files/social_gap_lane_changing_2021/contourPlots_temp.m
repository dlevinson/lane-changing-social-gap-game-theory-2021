% Plot density contour plots of each lane

% Data input
file_L1=xlsread('TrajectoryData.xlsx', 'Lane1');
file_L2=xlsread('TrajectoryData.xlsx', 'Lane2');

% colorbar limits
denColorbarLimit = [0,120];

% convert the input vectors into matrices (rows represent time, columns represent
% location), then transpose it, turning it from a time vs location matrix
% into a location vs time matrix)
denLone=transpose(vec2mat(LaneOne));
denLtwo=transpose(vec2mat(LaneTwo));

% Plot density contours
figure;

% LaneOne
subplot(2,2,1);
imagesc(denLone, denColorbarLimit);
title('Lane 1');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal');
set(gca, 'Position', [0.06,0.61,0.36,0.34]);
set(gca, 'Yticklabel', [250, 500, 750, 1000]);

% LaneTwo
subplot(2,2,2);
imagesc(denLtwo, denColorbarLimit);
title('Lane 2');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal');
set(gca, 'Position', [0.50,0.61,0.36,0.34]);
set(gca, 'Yticklabel', [250, 500, 750, 1000]);

% % Right lane
% subplot(2,2,3);
% imagesc(denRight, denColorbarLimit);
% title('Lane 3');
% xlabel('Time (min)');
% ylabel('Location (m)');
% set(gca,'YDir','normal')
% set(gca, 'Position', [0.06,0.1,0.36,0.34]);
% set(gca, 'Yticklabel', [250, 500, 750, 1000]);

% Big colourbar on the right
set(colorbar, 'Position', [.91 .1 .03 .85]);

% Ramp - count
subplot(2,2,4);
plot(time,ramp,'-x');
axis([0,120,0,50]);
xlabel('Time (min)');
ylabel('Vehicles');
title('Ramp Vehicle Count');
set(gca,'FontSize',30);
set(gca,'Position',[0.50,0.1,0.36,0.34]);

% Make text on axes bigger
set(findobj(gcf,'type','axes'),'FontSize',15);

% Use different colormap scheme
colormap jet

% Add label to colorbar
ax1 = axes('Position',[0 0 39 0.7],'Visible','off');
axes(ax1)
c= text(.025,0.6,'Density (veh/km)','FontSize',16);
set(c,'Rotation',90);