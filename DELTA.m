clc;
clear;
close all;

A = 1;
fm = 100;
fs = 500;
delta = 0.2;

% (a) Generate and Sample Message Signal
t = 0:0.00001:0.05;
ts = 0:1/fs:0.05;

m = A*sin(2*pi*fm*t);
ms = A*sin(2*pi*fm*ts);

% (b) Delta Modulation Encoder
N = length(ms);
bits = zeros(1,N);
previous = 0;

for i = 1:N
    if ms(i) >= previous
        bits(i) = 1;
        previous = previous + delta;
    else
        bits(i) = 0;
        previous = previous - delta;
    end
end

disp('Encoded Bitstream:');
disp(bits);

% (c) Delta Modulation Decoder
r = zeros(1,N);
previous = 0;

for i = 1:N
    if bits(i) == 1
        previous = previous + delta;
    else
        previous = previous - delta;
    end
    r(i) = previous;
end

% (d) Visualization
figure;

subplot(4,1,1);
plot(t,m);
title('Original Message Signal');
grid on;

subplot(4,1,2);
stem(ts,ms);
title('Sampled Signal');
grid on;

subplot(4,1,3);
stairs(ts,bits);
title('Encoded Bitstream');
grid on;

subplot(4,1,4);
plot(t,m,'b');
hold on;
stairs(ts,r,'r');
title('Original vs Reconstructed Signal');
legend('Original','Reconstructed');
grid on;
xlabel('Time (s)');
