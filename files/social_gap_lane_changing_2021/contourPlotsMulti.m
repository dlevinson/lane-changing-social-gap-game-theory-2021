% Plot density contour plots of each lane and the ramp counts (run the appropriate mat file first)

% number of detectors per lane
numDetectors = 100;

% colorbar limits
denColorbarLimit = [0,120];

% convert the input vectors into matrices (rows represent time, columns represent
% location), then transpose it, turning it from a time vs location matrix
% into a location vs time matrix)
denLeft=transpose(vec2mat(densityLeft, numDetectors));
denMiddle=transpose(vec2mat(densityMiddle, numDetectors));
denRight=transpose(vec2mat(densityRight, numDetectors));

% Plot density contours
figure;

% Left lane
subplot(2,2,1);
imagesc(denLeft, denColorbarLimit);
title('Lane 1');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal');
set(gca, 'Position', [0.06,0.61,0.36,0.34]);
set(gca, 'Yticklabel', [1000,2000,3000,4000,5000]);

% Middle lane
subplot(2,2,2);
imagesc(denMiddle, denColorbarLimit);
title('Lane 2');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal');
set(gca, 'Position', [0.50,0.61,0.36,0.34]);
set(gca, 'Yticklabel', [1000,2000,3000,4000,5000]);

% Right lanes
subplot(2,2,3);
imagesc(denRight, denColorbarLimit);
title('Lane 3');
xlabel('Time (min)');
ylabel('Location (m)');
set(gca,'YDir','normal')
set(gca, 'Position', [0.06,0.1,0.36,0.34]);
set(gca, 'Yticklabel', [1000,2000,3000,4000,5000]);

% Big colourbar on the right
set(colorbar, 'Position', [.91 .1 .03 .85]);

% Ramp - count
subplot(2,2,4);
plot(time,ramp1,'DisplayName','Ramp 1');hold on
plot(time,ramp2,':','DisplayName','Ramp 2');
plot(time,ramp3,'--','DisplayName','Ramp 3');
plot(time,ramp4,'DisplayName','Ramp 4');
plot(time,ramp5,'-.','DisplayName','Ramp 5');
axis([0,120,0,170]);
legend('show','orientation','horizontal');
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