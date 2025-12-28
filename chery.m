clc; clear; close all;

fs = 1000;
fp1 = 100; fp2 = 300;
Wp1 = fp1/(fs/2);
Wp2 = fp2/(fs/2);
N = 4;
Rp = 1;
Rs = 20;

[b_lp1, a_lp1] = cheby1(N, Rp, Wp1, 'low');
[b_hp1, a_hp1] = cheby1(N, Rp, Wp1, 'high');
[b_bp1, a_bp1] = cheby1(N, Rp, [Wp1 Wp2], 'bandpass');
[b_bs1, a_bs1] = cheby1(N, Rp, [Wp1 Wp2], 'stop');

[h_lp1, w] = freqz(b_lp1, a_lp1);
h_hp1 = freqz(b_hp1, a_hp1, w);
h_bp1 = freqz(b_bp1, a_bp1, w);
h_bs1 = freqz(b_bs1, a_bs1, w);

figure(1);

subplot(2, 2, 1);
plot(w/pi, 20*log10(abs(h_lp1)), 'b', 'LineWidth', 2);
title('Chebyshev-I Lowpass');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 2);
plot(w/pi, 20*log10(abs(h_hp1)), 'r', 'LineWidth', 2);
title('Chebyshev-I Highpass');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 3);
plot(w/pi, 20*log10(abs(h_bp1)), 'g', 'LineWidth', 2);
title('Chebyshev-I Bandpass');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 4);
plot(w/pi, 20*log10(abs(h_bs1)), 'm', 'LineWidth', 2);
title('Chebyshev-I Bandstop');
xlabel('Normalized Frequency (\times\pi rad/sample)');
grid on;
axis([0 1 -100 5]);

[b_lp2, a_lp2] = cheby2(N, Rs, Wp1, 'low');
[b_hp2, a_hp2] = cheby2(N, Rs, Wp1, 'high');
[b_bp2, a_bp2] = cheby2(N, Rs, [Wp1 Wp2], 'bandpass');
[b_bs2, a_bs2] = cheby2(N, Rs, [Wp1 Wp2], 'stop');

h_lp2 = freqz(b_lp2, a_lp2, w);
h_hp2 = freqz(b_hp2, a_hp2, w);
h_bp2 = freqz(b_bp2, a_bp2, w);
h_bs2 = freqz(b_bs2, a_bs2, w);

figure(2);

subplot(2, 2, 1);
plot(w/pi, 20*log10(abs(h_lp2)), 'b', 'LineWidth', 2);
title('Chebyshev-II Lowpass');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 2);
plot(w/pi, 20*log10(abs(h_hp2)), 'r', 'LineWidth', 2);
title('Chebyshev-II Highpass');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 3);
plot(w/pi, 20*log10(abs(h_bp2)), 'g', 'LineWidth', 2);
title('Chebyshev-II Bandpass');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude (dB)');
grid on;
axis([0 1 -100 5]);

subplot(2, 2, 4);
plot(w/pi, 20*log10(abs(h_bs2)), 'm', 'LineWidth', 2);
title('Chebyshev-II Bandstop');
xlabel('Normalized Frequency (\times\pi rad/sample)');
grid on;
axis([0 1 -100 5]);