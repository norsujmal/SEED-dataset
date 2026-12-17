%%

EEG.etc.eeglabvers = '2026.0.0'; % this tracks which version of EEGLAB is being used, you may ignore it
EEG = pop_loadcnt('.cnt file' , 'dataformat', 'auto', 'memmapfile', '');
EEG.setname='1_2_manual';

%%

% Visual insepction - time serires
pop_eegplot(EEG);


% Visual insepction - PSD
figure,
spectopo(EEG.data, 0, EEG.srate);
xlim([0 70]);

%%

EEG.event

