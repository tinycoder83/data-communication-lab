clc;
clear;
close all;

fm = 100;
fc = 1000;
fs = 10000;
mu = 0.5;

t = 0:1/fs:0.03;

% (a) Message and Carrier
m = sin(2*pi*fm*t);
c = cos(2*pi*fc*t);

% (b) AM Modulation
am = (1+mu*m).*c;

% (c) Envelope
upper = 1+mu*m;
lower = -upper;

Emax = max(upper);
Emin = min(upper);

mu_cal = (Emax-Emin)/(Emax+Emin);

disp('Modulation Index:');
disp(mu_cal);

figure;

subplot(4,1,1);
plot(t,m);
title('Message Signal');
grid on;

subplot(4,1,2);
plot(t,c);
title('Carrier Signal');
grid on;

subplot(4,1,3);
plot(t,am);
title('AM Signal');
grid on;

subplot(4,1,4);
plot(t,am);
hold on;
plot(t,upper,'r--');
plot(t,lower,'k--');
title('AM Signal with Envelope');
legend('AM','Upper','Lower');
grid on;
