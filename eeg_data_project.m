cd('C:\Users\jasmi\Downloads\Data-analyysi\harjoitustyö')

load eeg_data.mat

fs = 250;
t = (0:length(VEOG)-1)/fs;

plot(t,VEOG)
title('VEOG signal')
xlabel('Time (s)')
ylabel('Amplitude (\muV)')

!git add .
!git commit -m "Added VEOG plot"
!git push
