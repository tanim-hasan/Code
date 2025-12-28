clc; clear; close all;

N = 4;
fs = 1000;
f1 = 200;  
f2 = 400;

[b,a] = butter(N,[f1 f2]/(fs/2),'bandpass');

[h,f] = freqz(b,a,4096,fs);
plot(f,20*log10(abs(h)),'r','LineWidth',2);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Butterworth Bandpass Filter (200–400 Hz) - Order 8');
xlim([0 fs/2]);
