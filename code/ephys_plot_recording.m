% EPHYS_PLOT_RECORDING.m plots electrophysiology and treadmill data of a specific recording 
% 
% Files required: 
%    treadmill_ephys_*.mat

% Author: Chris J. Dallmann 
% Affiliation: University of Wuerzburg
% Last revision: 16-December-2026

% ------------- BEGIN CODE -------------

clear
clc
 
% Settings
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
recording = 13;

% Load data
load(fullfile('..','data',dataset))
disp(data(recording).experiment)

% Plot time series
f = figure;
if contains(dataset,'walking')
    n_panels = 5;
elseif contains(dataset,'flight')
    n_panels = 4;
elseif contains(dataset,'pushing')
    n_panels = 3;
end
s1 = subplot(n_panels,1,1);
    hold on
    plot(data(recording).time_ephys, data(recording).membrane_potential, 'k')
    plot(data(recording).time_ephys(data(recording).spike_events), data(recording).membrane_potential(data(recording).spike_events), 'm.')
    hold off
    set(gca,'Color','none','XTickLabel','','ylim',[min(data(recording).membrane_potential)-2, max(data(recording).membrane_potential)+2])
    ylabel('Voltage (mV)')
    grid on
    box off

s2 = subplot(n_panels,1,2);
    plot(data(recording).time_ephys, data(recording).spike_rate, 'k')   
    
    set(gca,'Color','none','XTickLabel','')
    ylabel('Spike rate (Hz)')
    grid on
    box off

s3 = subplot(n_panels,1,3);
    plot(data(recording).time_ephys, data(recording).movement, 'k')
    set(gca,'Color','none','ytick',[0,1],'ylim',[-.5,1.5])
    ylabel('Moving')
    grid on
    box off
    if n_panels == 3
        xlabel('Time (s)')
        linkaxes([s1,s2,s3],'x')
    else
        set(gca,'XTickLabel','')
    end

if contains(dataset,'walking') || contains (dataset,'flight')
    s4 = subplot(n_panels,1,4);
    if contains(dataset,'walking')
        plot(data(recording).time_treadmill, data(recording).translational_speed, 'k')
        set(gca,'Color','none','XTickLabel','','ylim',[-.5, max(data(recording).translational_speed)+1])
        ylabel('Translational speed (mm/s)')
    else
        plot(data(recording).time_ephys, data(recording).tachometer, 'k')
        set(gca,'Color','none','ylim',[-10,10])
        ylabel('Tachometer')
    end
    grid on
    box off
    if n_panels == 4
        xlabel('Time (s)')
        linkaxes([s1,s2,s3,s4],'x')
    end
end
    
if contains(dataset,'walking')
    s5 = subplot(n_panels,1,5);
    plot(data(recording).time_treadmill, data(recording).angular_speed, 'k')
    set(gca,'Color','none','ylim',[-.5, max(data(recording).angular_speed)+10])
    ylabel('Angular speed (deg/s)')
    set(gca,'Color','none')
    xlabel('Time (s)')
    grid on
    box off
    linkaxes([s1,s2,s3,s4,s5],'x')
end

zoom_in = [300,333];
%set(s1,'xlim',zoom_in)


% Calculate trajectory 
sampling_rate = 50; % Hz
x = data(recording).forward_velocity(:) / sampling_rate; % mm per frame
y = data(recording).lateral_velocity(:) / sampling_rate; % mm per frame
z = deg2rad(data(recording).angular_velocity(:)) / sampling_rate; % rad per frame

heading = [0; cumsum(z)]; % Heading at frame start (n+1)
heading_mid = heading(1:end-1) + z/2; % Heading at the middle of each frame

dx = x .* cos(heading_mid) - y .* sin(heading_mid);
dy = x .* sin(heading_mid) + y .* cos(heading_mid);

x = [0; cumsum(dx)];
y = [0; cumsum(dy)];

time_ephys = data(recording).time_ephys;
time_treadmill = data(recording).time_treadmill;
rate = spline(time_ephys, data(recording).spike_rate, time_treadmill);

% Plot trajectory color-coded by spike rate 
start_time = 1; % s
end_time = 121; % s

win = find(time_treadmill>=start_time,1,'first'):find(time_treadmill>=end_time,1,'first');
xs = x(1:end-1); 
ys = y(1:end-1);
xs = xs(win); xs = xs-xs(1);
ys = ys(win); ys = ys-ys(1);
z = zeros(size(xs));
rate = rate(win);

figure
hold on
scatter(-ys, xs, 8, rate, 'filled')
axis equal; view(2); 
cb = colorbar;  cb.Label.String = 'Spike rate (Hz)';
set(gca,'color','w')
clim([0 max(rate)]);
tick = 1:10*sampling_rate:numel(xs); % Indicate every 10 s
plot(-ys(tick), xs(tick), 'k.', 'MarkerSize', 12)
set(gca,'Color','none')