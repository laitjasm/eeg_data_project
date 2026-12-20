load eeg_data.mat

% tehdään 3 eri kuvaajaa

% 1. alkuperäiset EEG-signaalit ja VEOG
% 2. estimoidut silmänräpäytys häiriöt
% 3. puhdistetut EEG-signaalit

% alkuperäiset signaalit
t = 0:0.004:8; % askelpituus on 1/sampling rate
<<<<<<< HEAD
b = 600; % signaalien pystysuuntainen siirto kuvaajissa
=======
b = 600; % vakiotermi
>>>>>>> cd3b42881f042c1821ff161b1f3c20daf26fe623

% plotataan signaalit samaan kuvaan
f1 = figure;
plot(t,VEOG);
hold on;
plot(t,FPZ+b);
plot(t,FZ+2*b);
plot(t,CZ+3*b);
plot(t,PZ+4*b);
plot(t,OZ+5*b);
<<<<<<< HEAD

% kirjoitetaan signaalien nimet y-akselille
yticks([0, b, 2*b, 3*b, 4*b, 5*b])
yticklabels({"VEOG","FPZ","FZ","CZ","PZ","OZ"})

% vaihdetaan x-akselin nimi
xlabel("t(s)");
xlim([0 8]);
title("Alkuperäiset EEG-signaalit ja VEOG")
grid on;
hold off;

% muodostetaan havaintomatriisi
H = [VEOG(:),ones(length(VEOG),1)];

% yhdistetään EEG-signaalit matriisiksi
z = [FPZ(:), FZ(:), CZ(:), PZ(:), OZ(:)];

% estimoidaan parametrit PNS-menetelmällä
theta = H\z;

% lasketaan estimoidut silmänräpäytyshäiriöt
z_VEOG_est = VEOG(:)*theta(1,:);

% plotataan estimoidut häiriöt samaan kuvaan
f2 = figure;
plot(t,z_VEOG_est(:,1));
hold on;
plot(t,z_VEOG_est(:,2)+b);
plot(t,z_VEOG_est(:,3)+2*b);
plot(t,z_VEOG_est(:,4)+3*b);
plot(t,z_VEOG_est(:,5)+4*b);

% kirjoitetaan signaalien nimet y-akselille
yticks([0, b, 2*b, 3*b, 4*b])
yticklabels({"FPZ", "FZ", "CZ", "PZ", "OZ"})

xlabel("t(s)");
xlim([0 8]);
title("Estimoidut silmänräpäytyshäiriöt");
grid on;
hold off;


% poistetaan estimoidut häiriöt EEG-signaaleista
z_clean = z - z_VEOG_est;

% plotataan puhdistetut EEG signaalit samaan kuvaan:
f3 = figure;
plot(t,z_clean(:,1));
hold on;
plot(t,z_clean(:,2)+b);
plot(t,z_clean(:,3)+2*b);
plot(t,z_clean(:,4)+3*b);
plot(t,z_clean(:,5)+4*b);

% kirjoitetaan signaalien nimet y-akselille
yticks([0, b, 2*b, 3*b, 4*b])
yticklabels({"FPZ","FZ","CZ","PZ","OZ"})

xlabel("t(s)");
xlim([0 8]);
title("Puhdistetut EEG-signaalit");
grid on;
hold off;

=======
% kirjoitetaan signaalien nimet y-akselille
yticks([0, b, 2*b, 3*b, 4*b, 5*b])
yticklabels({"VEOG","FPZ","FZ","CZ","PZ","OZ"})
% vaihdetaan x-akselin nimi
xlabel("t(s)");
>>>>>>> cd3b42881f042c1821ff161b1f3c20daf26fe623
