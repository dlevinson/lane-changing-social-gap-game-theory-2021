clear all; close all; clc;
file_WP=xlsread('DetectorData(withoutPL).xlsx');
warmup_time=150; % delete ticks for warming up
file_WP=flipud(transpose(unique(file_WP(warmup_time:end,2:end),'rows','stable')));
file_WP=xlsread('GEH.xlsx');
load lf_baseline.mat file_B
file_B=file_B(1:end-3,1:end-1);
err_Mat=(2*(file_WP-file_B).^2)./(file_WP+file_B); 
%err_Mat(err_Mat>10)=0;
GEH=prctile(err_Mat,85,'all');
