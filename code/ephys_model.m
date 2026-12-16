% EPHYS_MODEL.m computes linear regression models between electrophysiology and treadmill data 
% 
% Files required: 
%    treadmill_ephys_*.mat
%
% Toolboxes required:
%    Statistics and Machine Learning Toolbox

% Author: Chris J. Dallmann 
% Affiliation: University of Wuerzburg
% Last revision: 16-December-2026

% ------------- BEGIN CODE -------------

clear
clc

% Settings
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
speed_parameter = {'translational_speed'};
n_blocks = 5;
ephys_shift = 0.1; % s

% Load data
load(fullfile('..','data',dataset))

% Initialize variables
sampling_rate_ephys = 20000; % Hz 
recordings = 1:numel(data);
r2_state = [];
r2_full = [];
animal_ids = [];
for recording = recordings
    animal_ids = [animal_ids; data(recording).animal_id];
end 
unique_animal_ids = unique(animal_ids);
trials = [];
for recording = recordings
    trials = [trials; data(recording).trial];
end 

% Loop over animals
for n_animal = 1:numel(unique_animal_ids)
    
    % Initialize variables
    animal_id = unique_animal_ids(n_animal);
    trials_animal = trials(animal_ids==animal_id)';
    ephys_data_animal = [];
    state_data_animal = [];
    speed_data_animal = [];

    % Loop over trials
    for n_trial = 1:numel(trials_animal)
        recording = find(animal_ids==animal_id & trials==trials_animal(n_trial));

        % Get data
        ephys_data = data(recording).spike_rate;
        state_data = data(recording).movement;
        if length(speed_parameter)==1
            speed_data = data(recording).(speed_parameter{:}); 
        elseif length(speed_parameter)==2
            speed_data_1 = data(recording).(speed_parameter{1});
            speed_data_2 = data(recording).(speed_parameter{2}); 
        end

        % Upsample speed data 
        time_ephys = data(recording).time_ephys;
        time_treadmill = data(recording).time_treadmill;
        if length(speed_parameter)==1
            speed_data = spline(time_treadmill, speed_data, time_ephys);
        elseif length(speed_parameter)==2
            speed_data_1 = spline(time_treadmill, speed_data_1, time_ephys);
            speed_data_2 = spline(time_treadmill, speed_data_2, time_ephys);
        end

        % Shift electrophysiology data 
        n_frames = ephys_shift*sampling_rate_ephys;
        ephys_data(end-n_frames+1:end) = [];
        state_data(1:n_frames) = []; 
        if length(speed_parameter)==1
            speed_data(1:n_frames) = []; 
        elseif length(speed_parameter)==2
            speed_data_1(1:n_frames) = [];
            speed_data_2(1:n_frames) = [];
        end

        % Concatenate data across trials 
        ephys_data_animal = [ephys_data_animal; ephys_data];
        state_data_animal = [state_data_animal; state_data];
        if length(speed_parameter)==1
            speed_data_animal = [speed_data_animal; speed_data];
        elseif length(speed_parameter)==2
            speed_data_animal = [speed_data_animal; [speed_data_1, speed_data_2]];
        end
    end

    % Compute blocked cross-validation
    [r2_state(n_animal), r2_full(n_animal)] = ephys_cross_validation_r2( ...
        ephys_data_animal, ...
        state_data_animal, ...
        speed_data_animal, ...
        n_blocks);
end

diff_r2 = r2_full-r2_state;

% Wilcoxon signed rank test
[p,h,stats] = signrank(diff_r2)

% Plot data
figure
hold on
for n_animal = 1:numel(unique_animal_ids)
    plot([1 2], [r2_state(n_animal) r2_full(n_animal)], '-k')
end
xlim([0.5 2.5]); xticks([1 2]); xticklabels({'State','State + speed'})
ylim([0,1]), ylabel('Cross-validated R^2'); box off; set(gca, 'Color','none')