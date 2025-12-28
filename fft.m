clc;
clear;
close all;

x = [0, 1, 2, 3, 4, 5, 6, 7];

X = my_fft(x);

disp('Input x:');
disp(x);

disp('FFT Result X:');
disp(X);

function X = my_fft(x)
    N = length(x);
    
    if N == 1
        X = x;
        return;
    end
    
    xe = x(1:2:end);
    xo = x(2:2:end);
    
    Xe = my_fft(xe);
    Xo = my_fft(xo);
    
    X = zeros(1, N);
    
    for k = 0:(N/2 - 1)
        tf = exp(-2i * pi * k / N);
        X(k + 1) = Xe(k + 1) + tf * Xo(k + 1);
        X(k + N/2 + 1) = Xe(k + 1) - tf * Xo(k + 1);
    end
end