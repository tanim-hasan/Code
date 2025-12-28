clc;
clear all;
close all;

x = [1 1 2 2 3 3];
N = length(x);

X = zeros(1, N);

for k = 0:N-1
    for n = 0:N-1
        X(k+1) = X(k+1) + x(n+1) * exp(-1j * 2 * pi * k * n / N);
    end
end

disp('DFT values (X[k]):');
disp(X);

k = 0:N-1;
subplot(2,1,1);
stem(k, abs(X), 'filled');
title('Magnitude Spectrum');
xlabel('k'); ylabel('|X(k)|');

subplot(2,1,2);
stem(k, angle(X), 'filled');
title('Phase Spectrum');
xlabel('k'); ylabel('∠X(k) (rad)');
