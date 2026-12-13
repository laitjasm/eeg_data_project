% Mene projektikansioon
cd('C:\Users\jasmi\Downloads\Data-analyysi\harjoitustyö')

% Luo uusi Git-repository
!git init

% Lisää kaikki tiedostot
!git add .

% Tee ensimmäinen commit
!git commit -m "Initial commit"

% Lisää GitHub-repository
!git remote add origin https://github.com/laitjasm/eeg_data_project.git

% Vaihda päähaaran nimeksi main
!git branch -M main

% Lähetä GitHubiin
!git push -u origin main