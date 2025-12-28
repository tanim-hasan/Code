clc;
clear;
close all;
X = [28.0000, -4.0000 + 9.6569i, -4.0000 + 4.0000i, -4.0000 + 1.6569i, -4.0000, -4.0000 - 1.6569i, -4.0000 - 4.0000i, -4.0000 - 9.6569i];
N = length(X);

disp('Input X (FFT of [0,1,2,3,4,5,6,7]):');
disp(X);
xcc = my_ifft_recursive(X) / N;
xcr = real(xcc);
disp('Reconstructed x:');
disp(xcr);

function x = my_ifft_recursive(X)
    N = length(X);
    if N == 1
        x = X;
        return;
    end
    Xe = X(1:2:end);
    Xo = X(2:2:end);
    
    xe = my_ifft_recursive(Xe);
    xo = my_ifft_recursive(Xo);
    
    x = zeros(1, N);
    
    for k = 0:(N/2 - 1)
        tf = exp(2i * pi * k / N);
        x(k + 1) = xe(k + 1) + tf * xo(k + 1);
        x(k + N/2 + 1) = xe(k + 1) - tf * xo(k + 1);
    end
end