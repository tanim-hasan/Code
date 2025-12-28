clc;
clear all;
close all;

X = [3, 2+1j, 1, 2-1j];
N = length(X);

x = zeros(1, N);

for n = 0:N-1
    for k = 0:N-1
        x(n+1) = x(n+1) + X(k+1) * exp(1j * 2 * pi * k * n / N);
    end
    x(n+1) = x(n+1) / N; 
end

disp('IDFT values (x[n]):');
disp(x);

n = 0:N-1;
stem(n, real(x), 'filled');
title('x[n]');
xlabel('n'); ylabel('Re{x[n]}');

