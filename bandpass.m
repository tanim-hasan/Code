clc; 
clear all; 
close all;

n = 51;
wp = 0.3;
ws = 0.7;
wn = [wp ws];
y = hamming(n);

b1 = fir1(n-1, wn, 'bandpass', y);
[h1, o1] = freqz(b1, 1, 256);
m1 = 20*log10(abs(h1));

b2 = fir1(n-1, wn, 'stop', y);
[h2, o2] = freqz(b2, 1, 256);
m2 = 20*log10(abs(h2));

figure;
subplot(2,2,1);
plot(o1/pi, m1, 'g', 'LineWidth', 2);
title('Bandpass Magnitude Response');
ylabel('Gain (dB)');
xlabel('Normalized Frequency');

subplot(2,2,2);
plot(o1/pi, angle(h1), 'r', 'LineWidth', 2);
title('Bandpass Phase Response');
ylabel('Phase (radians)');
xlabel('Normalized Frequency');

subplot(2,2,3);
plot(o2/pi, m2, 'g', 'LineWidth', 2);
title('Bandstop Magnitude Response');
ylabel('Gain (dB)');
xlabel('Normalized Frequency');

subplot(2,2,4);
plot(o2/pi, angle(h2), 'r', 'LineWidth', 2);
title('Bandstop Phase Response');
ylabel('Phase (radians)');
xlabel('Normalized Frequency');
