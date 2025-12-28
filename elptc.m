clc; clear; close all;

fs = 1000;
fp1 = 100; fp2 = 300;
Wp1 = fp1/(fs/2);
Wp2 = fp2/(fs/2);
N = 4;
Rp = 1;
Rs = 30;

[b_lp, a_lp] = ellip(N, Rp, Rs, Wp1, 'low');
[b_hp, a_hp] = ellip(N, Rp, Rs, Wp1, 'high');
[b_bp, a_bp] = ellip(N, Rp, Rs, [Wp1 Wp2], 'bandpass');
[b_bs, a_bs] = ellip(N, Rp, Rs, [Wp1 Wp2], 'stop');

[h_lp, w] = freqz(b_lp, a_lp);
h_hp = freqz(b_hp, a_hp, w);
h_bp = freqz(b_bp, a_bp, w);
h_bs = freqz(b_bs, a_bs, w);

figure;

subplot(2, 2, 1);
plot(w/pi, 20*log10(abs(h_lp)), 'b', 'LineWidth', 2);
title('Elliptic Lowpass');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 2);
plot(w/pi, 20*log10(abs(h_hp)), 'r', 'LineWidth', 2);
title('Elliptic Highpass');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 3);
plot(w/pi, 20*log10(abs(h_bp)), 'g', 'LineWidth', 2);
title('Elliptic Bandpass');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 4);
plot(w/pi, 20*log10(abs(h_bs)), 'm', 'LineWidth', 2);
title('Elliptic Bandstop');
xlabel('Normalized Frequency (\times\pi rad/sample)');
grid on;
axis([0 1 -100 5]);