clc; clear; close all;

N  = 4;
fs = 1000;
f1 = 80;
f2 = 200;

[b,a] = butter(N,[f1 f2]/(fs/2),'stop');

[h,f] = freqz(b,a,4096,fs);
plot(f,20*log10(abs(h)),'r','LineWidth',2.5);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Butterworth Bandstop Filter (80–200 Hz)');
xlim([0 fs/2]);

hold on;
line([f1 f1],[-80 5],'Color','k','LineStyle','--');
line([f2 f2],[-80 5],'Color','k','LineStyle','--');
