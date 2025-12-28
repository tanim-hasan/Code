clc; clear; close all;

fs = 1000;
t = 0:1/fs:1;

x = square(2*pi*20*t);
N = length(x);
X = fft(x);
Px = (1/N) * (abs(X).^2);
f = (0:N-1)*(fs/N);
figure;

subplot(3,1,1);
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Amplitude');
title('Repeated Signal x[n]');
grid on;

subplot(3,1,2);
stem(f, abs(X), 'filled');
xlabel('Frequency (Hz)');
ylabel('X(f)');
title('Magnitude of FFT');
xlim([0 fs/2]);
grid on;

subplot(3,1,3);
plot(f, Px, 'r', 'LineWidth', 1.7);
xlabel('Frequency (Hz)');
ylabel('Power');
title('Estimated Power Spectrum using P = (1/N)*X(f)^2');
xlim([0 fs/2]);
grid on;
