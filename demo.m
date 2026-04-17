%% Demo

path = pwd + "/CA01_01.wav";
[d, fs] = audioread(path); % speech utterance
d = [zeros(1,fs/2), d'];   % add 0.5s of space at beginning
t = (0:length(d)-1) / fs;

v_wgn = wgn(1,length(d),-31); % white noise
v_brown = filter(db2mag(-31 + 13.97), [1, -0.99], v_wgn); % brown noise
x = d + v_brown;           % speech + noise (~0 dB SNR)

vad = ones(1, length(x));  % vad signal
vad(1:round(0.5*fs)) = 0;

y = wienerfilt(x, vad, fs, 0.98, 0.92, 0.05);

% plotting
figure(1); tiledlayout(3,1)
nexttile
plot(t, d); xlim([0,3.2])
title('Speech Signal')
nexttile
plot(t, x); xlim([0,3.2])
title('Speech + Noise @ ~0dbSNR')
nexttile
plot(t, y); xlim([0,3.2])
title('Wiener Filtered Signal Output')

%soundsc(demo, fs)
