load eeg_data.mat

% tehdään 3 eri kuvaajaa
% 1. alkuperäiset EEG-signaalit ja VEOG
% 2. estimoidut silmänräpäytys häiriöt
% 3. puhdistetut EEG-signaalit

% alkuperäiset signaalit
t = 0:0.004:8; % askelpituus on 1/sampling rate
b = 600; % vakiotermi

% plotataan signaalit samaan kuvaan
f1 = figure;
plot(t,VEOG);
hold on;
plot(t,FPZ+b);
plot(t,FZ+2*b);
plot(t,CZ+3*b);
plot(t,PZ+4*b);
plot(t,OZ+5*b);
% kirjoitetaan signaalien nimet y-akselille
yticks([0, b, 2*b, 3*b, 4*b, 5*b])
yticklabels({"VEOG","FPZ","FZ","CZ","PZ","OZ"})
% vaihdetaan x-akselin nimi
xlabel("t(s)");
