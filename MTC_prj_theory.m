clc;
clear;
close all;

t = 0:0.001:1;

tx = sin(2*pi*5*t);

noise = 3.0 * randn(size(t));
rx = tx + noise;

mean_tx = mean(tx);
mean_rx = mean(rx);

num = sum((tx - mean_tx).*(rx - mean_rx));
den = sqrt(sum((tx - mean_tx).^2) * sum((rx - mean_rx).^2));

r = num / den;

[corr_vals, lags] = xcorr(rx, tx);

figure;

subplot(3,1,1)
plot(t, tx, 'b')
title('Transmitted Signal')
xlabel('Time')
ylabel('Amplitude')
grid on;

subplot(3,1,2)
plot(t, rx, 'g')
title('Received Signal (Noisy)')
xlabel('Time')
ylabel('Amplitude')
grid on;

subplot(3,1,3)
plot(lags, corr_vals, 'r')
title('Correlation Graph')
xlabel('Lag')
ylabel('Correlation')
grid on;

disp(['Karl Pearson Correlation Coefficient = ', num2str(r)])

if r > 0.7
    disp('Conclusion: Signals are Highly Similar')
elseif r > 0.3
    disp('Conclusion: Signals are Moderately Similar')
else
    disp('Conclusion: Signals are Not Similar')
end