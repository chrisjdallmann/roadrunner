# Instructions for recreating figures 
This document describes how to recreate the figures in Dallmann et al. (2026) [https://www.biorxiv.org/content/10.64898/2026.01.04.697356v1]. 

Data generated for this study will be available on Zenodo: [DOI to be added]. Download and extract it into the parallel folder `../data/`.

For connectome analyses, we used the datasets FAFB (version 783), BANC (version 888), MCNS (version 1.0), and MANC (version 1.2.1). Data were downloaded in November 2026 from https://codex.flywire.ai/api/download/. For each dataset, download the files described in `connectome_standardize_datasets.ipynb` and then run the script. It standardizes connectivity data and metadata across datasets, so the same analysis code runs on all of them. It writes `*_connections.csv` and `*_metadata.csv` for each dataset, which should go into `../data/`.  

For notebooks where specific cells are referenced, first run the cells at the top of the notebook that import libraries, define functions, and set general parameters (e.g., `data_dir`, `sampling_rate`). All other notebooks and MATLAB scripts can be run in full.


## Figure 1
Figure 1d: In `arena_analysis.ipynb`, run cell `Plot mean time course for a specific intensity` with these settings: 
```
dataset = "arena_rrn_cschrimson.csv"
color = "#00AEEF"
parameter_name = "speed" 
experiments = [1,2] 
intensity = 9
stimulus_duration = 10 
pre_duration = 5 
post_duration = 5 
```
Run cell again with `dataset = "arena_empty_cschrimson.csv"` and `color = "#000000"`.


Figure 1e: In `arena_analysis.ipynb`, run cell `Plot trajectories for a specific intensity` with these settings: 
```
dataset = "arena_rrn_cschrimson.csv"
color = "#00AEEF"
intensity = 9
experiments = [1] 
subtract_origin = False
stimulus_duration = 10 
``` 
Run cell again with `experiments = [2]`, then overlay the trajectories manually. The cell should be run separately for each experiment because different experiments can have different absolute x-y coordinates. Run cell again with `dataset = "arena_empty_cschrimson.csv"` and `color = "#000000"`.  


Figure 1f: In `arena_analysis.ipynb`, run cell `Plot mean of activation per animal and intensity` with these settings:
```
dataset = "arena_rrn_cschrimson.csv"
color = "#00AEEF"
parameter_name = "speed"
experiments = [1,2]
```
Run cell again with `dataset = "arena_empty_cschrimson.csv"` and `color = "#000000"`.  


Figure 1g: In `arena_analysis.ipynb`, run cell `Plot mean time course for a specific intensity` with these settings:
```
dataset = "arena_rrn_cschrimson_sinusoidal.csv"
color = "#00AEEF"
parameter_name = "speed" 
stimulus_duration = 5 
pre_duration = 0 
post_duration = 5 
animal_sex = ["female","male"]
```
Run cell again with `dataset = "arena_empty_cschrimson_sinusoidal.csv"` and `color = "#000000"`. 


Figure 1h: In `treadmill_walking_initiation_analysis.ipynb`, run cell `Plot swing phases of a specific trial` with these settings:
```
dataset = "treadmill_rrn_cschrimson_walking_initiation.csv"
parameter_name = "forward_velocity"
animal_id = 3
trial = 4
```

Figure 1i-j: In `treadmill_walking_initiation_analysis.ipynb`, first run cell `Compute latency and probability of swing phases` with these settings:
```
dataset = "treadmill_rrn_cschrimson_walking_initiation.csv"
color = "#00AEEF"
tolerance = 1 
```
Then run cell `Plot latencies` (Fig. 1i) and cell `Plot probability of legs to swing first` (Fig. 1j).
Run cells again with `dataset = "treadmill_rrn_cschrimson_walking_initiation_control.csv"` and `color = "#000000"`.


Figure 1k: In `arena_analysis.ipynb`, run cell `Plot mean of activation per animal and intensity` with these settings:
```
dataset = "arena_rrn_gtacr.csv"
color = "#00AEEF"
parameter_name = "speed"
experiments = [1,2]
```
Run cell again with `dataset = "arena_empty_gtacr.csv"` and `color = "#000000"`.


Figure 1l: In `arena_analysis.ipynb`, run cell `Plot probability histograms` with these settings:
```
datasets = ["arena_rrn_gtacr.csv", "arena_empty_gtacr.csv"]
colors = ["#00ADEE","#000000"]
parameter_name = "speed"
intensity = 9
```
Intensity `9` corresponds to 0.33 mW/mm<sup>2</sup>. 


Figure 1m: In `arena_analysis.ipynb`, run cell `Plot cumulative probability` with these settings:
```
datasets = ["arena_rrn_gtacr.csv", "arena_empty_gtacr.csv"]
colors = ["#00ADEE", "#000000"]
parameter_name = "speed"
intensity = 9 
threshold = 1
```
Intensity `9` corresponds to 0.33 mW/mm<sup>2</sup>. 


## Supplementary Figure 1
Supplementary Figure 1a: In `arena_analysis.ipynb`, run cell `Plot mean of activation per animal and intensity` with these settings:
```
dataset = "arena_rrn_cschrimson.csv"
color = "#00AEEF"
parameter_name = "speed"
experiments = [2]
```
Run cell again with `experiments = [1]`. In experiment 2, activation intensities were presented in increasing order. In experiment 1, activation intensities were presented in decreasing order. 


Supplementary Figure 1b: In `arena_analysis.ipynb`, run cell `Plot mean time course for a specific intensity` with these settings:
```
dataset = "arena_rrn_cschrimson_sinusoidal.csv"
color = "#00AEEF" 
parameter_name = "speed" 
stimulus_duration = 5 
pre_duration = 0 
post_duration = 5
animal_sex = ["female"]
```
Run cell again with `animal_sex = ["male"]` and `color = "#243E90"`. 


Supplementary Figure 1c: In `arena_analysis.ipynb`, run cell `Plot mean of activation per animal and repetition` with these settings:
```
dataset = "arena_rrn_gtacr.csv"
color = "#00AEEF" 
parameter_name = "speed" 
intensity = 1
experiments = [1,2]
stimulus_duration = 10 
```
Run cell again with `dataset = "arena_empty_gtacr.csv"` and `color = "#000000"`. 


Supplementary Figure 1d: In `arena_analysis.ipynb`, run cell `Plot probability histograms` with these settings:
```
datasets = ["arena_rrn_gtacr.csv", "arena_empty_gtacr.csv"]
colors = ["#00ADEE","#000000"]
parameter_name = "speed"
intensity = 1
```
Intensity `1` corresponds to 0.03 mW/mm<sup>2</sup>. Run cell again with intensities `3`, `5`, and `7` for 0.11, 0.18, and 0.26 mW/mm<sup>2</sup>. 


## Figure 2
Figure 2a: Run `connectome_plot_neurons.ipynb` with these settings:
```
connectome = "fafb_v783"
neurons_to_plot = "RRN"  
```


Figure 2b: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "fafb_v783"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = False 
n_iterations = 1 
source_neurons = "RRN"
```
For the relative outputs of neuron groups, see cell `Plot all-to-all connectivity matrix`.
For the number of source, intermediate, and target neurons, see cell `Display number of neurons per group`. 


Figure 2c: Run `connectome_plot_neurons.ipynb` with these settings:
```
connectome = "fafb_v783"
neurons_to_plot = "RRN_BPN"  
```


Figure 2d: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "fafb_v783"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = False 
n_iterations = 1 
source_neurons = "RRN_BPN"
```
For the relative outputs of neuron groups, see cell `Plot all-to-all connectivity matrix`.
For the number of source, intermediate, and target neurons, see cell `Display number of neurons per group`.
- `"source_1"`: RRN
- `"source_2"`: BPN
- `"intermediate_1_shared"`: Intermediate neurons postsynaptic to RRN projecting to shared DNs
- `"intermediate_2_shared"`: Intermediate neurons postsynaptic to BPN projecting to shared DNs
- `"intermediate_12"`: Intermediate neurons postsynaptic to both RRN and BPN
- `"target_12"`: Descending neurons downstream of RRN and BPN


Figure 2e: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "fafb_v783"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = True 
n_iterations = 10000 
source_neurons = "RRN_BPN" 
```
See output of cell `Plot distribution of shared output`. For RRN, set `data_to_plot = shared_source_1_output`. For BPN, set `data_to_plot = shared_source_2_output`. Adjust `reference_to_plot` manually. 


Figure 2f: Same as Figure 2d. See output of cell `Plot all-to-all connectivity matrix`. 
For the FAFB connectome, the number of output synapses of descending neurons in the brain is adjusted to the total number of output synapses that descending neurons make in the brain and nerve cord, estimated from the BANC dataset using `connectome_banc_dn_outputs.ipynb`. 


Figure 2g, left: Same as Figure 2d. See output of cell `Plot empirical CDF of net excitation`.  


Figure 2g, right: Same as Figure 2d. See output of cell `Plot consensus target cell types across connectomes`. 


Figure 2h: Run `connectome_vnc_interneuron_connectivity.ipynb` with these settings:
```
connectome = "mcns_v1" 
syn_thresh = 5
source_class = "consensus_dns"
target_class = "consensus_dns"
```
Use combinations of `consensus_dns` and `turning_dns` as `source_class` and `target_class`. Connection weights are stored in `df`. Run script again with `connectome = "banc_v888"`. 


Figure 2i: Run `connectome_plot_neurons.ipynb`. Set `neurons_to_plot = "DN_leg_cluster"` or `neurons_to_plot = "DN_Tct_cluster"`. For images of the brain, set `connectome = "fafb_v783"`. For images of the VNC, set `connectome = "manc_v121"`. Querying MANC data requires an authentication token from https://neuprint.janelia.org/account (enter your token in cell `Settings`).


## Supplementary Figure 2
Supplementary Figure 2a: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "banc_v888"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = True 
n_iterations = 10000 
source_neurons = "RRN_BPN" 
```
See output of cell `Plot distribution of shared output`. For RRN, set `data_to_plot = shared_source_1_output`. For BPN, set `data_to_plot = shared_source_2_output`. Adjust `reference_to_plot` manually. Run script again for `connectome = "mcns_v1"`.


Supplementary Figure 2b: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "banc_v888"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = False
n_iterations = 1 
source_neurons = "RRN_BPN" 
```
See output of cell `Plot all-to-all connectivity matrix`. Run script again with `connectome = "mcns_v1"`.


Supplementary Figure 2c:  Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "fafb_v783"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = False
n_iterations = 1 
source_neurons = "RRN_BPN" 
```
See output of cell `Plot distribution of neuron classes or neurotransmitters for intermediate neurons`. To plot super classes, set `category = "super_class"`. To plot neurotransmitters, set `category = "nt_type"`. Run script again with `connectome = "banc_v888"` and `connectome = "mcns_v1"`.


Supplementary Figure 2d: Run `connectome_brain_convergence.ipynb` with these settings:
```
connectome = "banc_v888"
syn_thresh = 5
nt_type_score_thresh = 0.62
nt_inhibitory_effect = ["GABA","GLUT"]
shuffle = False
n_iterations = 1 
source_neurons = "RRN_BPN" 
```
See output of cell `Plot empirical CDF of net excitation`. Run script again with `connectome = "mcns_v1"`.


Supplementary Figure 2e, left: Run `connectome_vnc_neuropil_connectivity.ipynb` with these settings:
```
connectome = "manc_v121"
syn_thresh = 5
```
Run script again with `connectome = 'banc_v888'` and `connectome = "mcns_v1"`.


Supplementary Figure 2e, right: Run `connectome_vnc_premotor_connectivity.ipynb` with these settings:
```
connectome = "manc_v121"
syn_thresh = 5
```
Run script again with `connectome = "banc_v888"` and `connectome = "mcns_v1"`.


Supplementary Figure 2f: Run `connectome_vnc_premotor_convergence.ipynb` with these settings:
```
connectome = "manc_v121"
syn_thresh = 5
```
Run script again with `connectome = "banc_v888"` and `connectome = "mcns_v1"`.


Supplementary Figure 2g: Run `connectome_vnc_interneuron_connectivity.ipynb` with these settings:
```
connectome = "mcns_v1" 
syn_thresh = 5
source_class = "consensus_dns"
target_class = "vnc_ins"
```
Connection weights are stored in `df`. Run script again with `connectome = "banc_v888"`. 


Supplementary Figure 2h: Run `connectome_brain_inputs.ipynb` with these settings:
```
connectome = "fafb_v783" 
syn_thresh = 5
```
Run script again with `connectome = "banc_v888"` and `connectome = "mcns_v1"`.


Supplementary Figure 2i, left: Run `connectome_graph_traversal.ipynb`.


Supplementary Figure 2i, right: Run `connectome_shortest_path.ipynb`.


## Figure 3
Figure 3a: To plot the neurons with synapses, run `connectome_plot_synapses.ipynb`. To plot the neuropils, run `connectome_plot_neuropils.ipynb`. 


Figure 3b: Run `connectome_plot_synapses.ipynb` and query the number of postsynaptic sites (`syn_in`) and presynaptic sites (`syn_out`) relative to the brain's midline. Querying MCNS data requires an authentication token from https://neuprint.janelia.org/account (enter your token in cell `Settings`).


Figure 3c: Run `treadmill_p2x2_analysis.ipynb`. In cell `Plot mean time series`, set `parameter_name = "forward_velocity"` and `ylim = [-1,3]` or `parameter_name = "angular_velocity"` and `ylim = [-30,30]`. 


Figure 3d: Run `treadmill_p2x2_analysis.ipynb`. In cell `Plot trajectories`, set `dataset = 'treadmill_rrn_p2x2.csv'` and `animal_id = 1`.  


Figure 3e: In `treadmill_p2x2_analysis.ipynb`, run cells `Compute curvature` and `Plot curvature across animals`.


## Supplementary Figure 3
Supplementary Figure 3a: In `treadmill_p2x2_analysis.ipynb`, run cells `Compute curvature` and `Plot curvature per animal`.


Supplementary Figure 3c, left: In `arena_analysis.ipynb`, run cell `Plot mean time course for a specific intensity` with these settings:
```
dataset = "arena_rrn_sparc_cschrimson.csv"
color = "#00AEEF" 
parameter_name = "forward_velocity" 
experiments = ["left","right"] 
intensity = 9
stimulus_duration = 10 
pre_duration = 5 
post_duration = 5 
```
Run cell again with `parameter_name = "angular_velocity"`. Run cell again with `experiments = ["bilateral"]` and `color = "#243E90"` and `experiments = ["empty"]` and `color = "#000000"`.


Supplementary Figure 3c, right: In `arena_analysis.ipynb`, run cell `Plot mean of activation per animal and intensity for SPARC data` with these settings:
```
dataset = "arena_rrn_cschrimson.csv"
colors = ["#243E90", "#00AEEF", "#000000"] 
parameter_name = "forward_velocity"

```
Run cell again with `parameter_name = "angular_velocity"`. 


## Figure 4
Figure 4a: Run `ephys_plot_recording.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
recording = 13;
```
The figure shows 300-333 s. 


Figure 4b: Run `ephys_movement_analysis.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
parameter_name = 'spike_rate';
```


Figure 4c: Run `ephys_transition_analysis.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
n_transitions_min = 3;
transition_type = 'onset';
parameter_name = 'membrane_potential_smoothed'; 
parameter_source = 'ephys';
pre_window = 1;
post_window = 1; 
plot_type = 'time_series'; 
subtract_baseline = true;
baseline_win = 0.5; 
```
To plot the spike rate, run script with `parameter_name = 'spike_rate'`.

To plot the speeds, run script with `parameter_source = 'treadmill'` and `subtract_baseline = false`. Set `parameter_name = 'translational_speed'` or `parameter_name = 'angular_speed'`.  


Figure 4d: Run `ephys_cross_correlation.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
ephys_parameter_name = 'spike_rate'; 
treadmill_parameter_name = 'translational_speed'; 
correlation_window = 3; 
```
Run script again with `treadmill_parameter_name = 'angular_speed'`. The script uses function `ephys_cross_validation_r2.m`.


Figure 4e: Run `ephys_speed_analysis.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
treadmill_parameter_name = 'translational_speed';
```

Figure 4f: Run `ephys_transition_analysis.m` with these settings: 
```
dataset = 'treadmill_ephys_rrn_gfp_pushing.mat';
n_transitions_min = 3;
transition_type = 'onset';
parameter_name = 'membrane_potential_smoothed'; 
parameter_source = 'ephys';
pre_window = 1; 
post_window = 5; 
plot_type = 'time_series'; 
subtract_baseline = true;
baseline_win = 0.5; 
```
To plot the spike rate, run script with `parameter_name = 'spike_rate'` and `subtract_baseline = false`. 


Figure 4g: Same as Figure 4f, but with `dataset = 'treadmill_ephys_rrn_gfp_flight.mat'`.


Figure 4h, left: Run `ephys_movement_analysis.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_pushing.mat'; 
parameter_name = 'spike_rate';
```

Figure 4h, right: Same as Figure 4h left, but with `dataset = 'treadmill_ephys_rrn_gfp_flight.mat'`.


## Supplementary Figure 4  
Supplementary Figure 4a: Run `ephys_plot_recording.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
recording = 13;
```
The figure shows 1-121 s. 


Supplementary Figure 4b: Run `ephys_speed_analysis.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
treadmill_parameter_name = 'angular_speed';
```


Supplementary Figure 4c: Run `ephys_model.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_walking.mat';
speed_parameter = {'translational_speed'};
n_blocks = 5;
ephys_shift = 0.1;
```
This compares a state-only model with a state plus translational speed model. To compare the state-only model with a state plus angular speed or state plus translational and angular speed model, run script again with `speed_parameter = {'angular_speed'}` and `speed_parameter = {'translational_speed','angular_speed'}`, respectively. 


Supplementary Figure 4d: Run `ephys_plot_recording.m` with these settings: 
```
dataset = 'treadmill_ephys_rrn_gfp_pushing.mat';
recording = 1;
```
The figure shows 1-27 s. 


Supplementary Figure 4e: Run `ephys_plot_recording.m` with these settings:
```
dataset = 'treadmill_ephys_rrn_gfp_flight.mat';
recording = 5;
```
The figure shows 35-105 s. 


## Figure 5
Figure 5a: Run `treadmill_transition_analysis.ipynb`. In cell `Plot mean probability`, set `behavior_before = "resting"`, `behavior_before = "grooming"`, or `behavior_before = "flight"`. 


Figure 5c: Run `gap-crossing_analysis.ipynb`. In cell `Plot probability of behavior per phase`, set `dataset = "gap_empty_cschrimson.csv"`, `dataset = "gap_rrn_cschrimson.csv"`, or `dataset = "gap_mdn_cschrimson.csv"`. 
For sample sizes, run cell `Display sample size`.


Figure 5d: Same as Figure 5c. Probability is shown in cell `Compute mean probability to cross during phases 1-3`.


Figure 5e: In `gap-crossing_analysis.ipynb`, run cell `Plot cross duration`.


## Supplementary Figure 5
Supplementary Figure 5a: Same as Figure 5c.


Supplementary Figure 5b: In `gap-crossing_analysis.ipynb`, run cell `Plot body lengths`.


Supplementary Figure 5c: In `gap-crossing_analysis.ipynb`, run cell `Plot latency to move` with `per_trial = False`.