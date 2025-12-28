clc; clear; close all;
N = 4;
Wp = 0.2;
[b,a] = butterhighpass(N, Wp);
[h,w] = freqz(b,a,1024);
plot(w/pi,20*log10(abs(h)),'r','LineWidth',2);
title('Butterworth Highpass Filter');
xlabel('Normalized Frequency');
ylabel('Magnitude (dB)'); grid on;

function [b,a] = butterhighpass(N,Wp)
    Wc = cot(pi*Wp/2);
    k = 0:N-1;
    theta = (2*k+1)*pi/(2*N);
    pk = -sin(theta) + 1j*cos(theta);
    den = 1;
    for m = 1:N
        den = conv(den,[1 -pk(m)]);
    end
    num = [1 zeros(1,N-1) (-1)^N];
    gain = real(polyval(den,0));
    num = num / gain;
    pow = N:-1:0;
    num = num .* (Wc.^pow);
    [b,a] = bilinear(num,den,1);
    a = a / a(1);
    b = b / a(1);
end