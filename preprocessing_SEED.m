%%
EEG = pop_resample(EEG, 200); % downsampling to 200 Hz

%%
assert(EEG.srate == 200);

EEG_before_filter = EEG;

[EEG, filter_command, filter_coeff] = pop_eegfiltew(EEG, 'locutoff', 0.5, 'hicutoff', 70); % bandpass filter between 0.5 to 70 Hz

%%
[ALLEEG, EEG, CURRENTSET] = eeg_store(ALLEEG, EEG, CURRENTSET) % renew data list and screen of EEGLAB
eeglab redraw;