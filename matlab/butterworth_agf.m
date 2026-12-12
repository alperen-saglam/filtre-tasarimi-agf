% 1,3 kHz, 2. dereceden analog Butterworth alçak geçiren filtre (AGF)
% Genlik ve faz cevabını çizer, ölçüm frekanslarındaki kazancı yazdırır.
clc; clear; close all;

%% Tasarım parametreleri
n  = 2;          % filtre derecesi
fc = 1300;       % kesim frekansı (Hz)
wc = 2*pi*fc;    % kesim frekansı (rad/s)

%% Analog Butterworth alçak geçiren filtre
[b, a] = butter(n, wc, 'low', 's');
fprintf('H(s) = %.4e / (s^2 + %.1f s + %.4e)\n', b(end), a(2), a(3));

%% Frekans cevabı (x ekseni Hz)
f = linspace(1, 5000, 5000);       % 1 Hz - 5 kHz
H = freqs(b, a, 2*pi*f);
kazanc = abs(H);
faz = angle(H)*180/pi;

%% Ölçüm frekanslarındaki değerler
f_olcum = [325 975 1300 1950 2600 3900];
H_olcum = freqs(b, a, 2*pi*f_olcum);
fprintf('\n  f (Hz)  Kazanc (V/V)  Faz (derece)\n');
fprintf('%8d %10.3f %10.1f\n', [f_olcum; abs(H_olcum); angle(H_olcum)*180/pi]);

%% Grafikler
figure('Color','w');
subplot(2,1,1)
plot(f, kazanc, 'b', 'LineWidth', 1.5); grid on; hold on
plot(fc, 1/sqrt(2), 'ro', 'MarkerFaceColor', 'r')
text(fc+100, 1/sqrt(2)+0.07, 'f_c = 1300 Hz, K = 0,707')
xlabel('Frekans (Hz)'); ylabel('Gerilim Kazancı (V/V)')
title('Genlik Cevabı'); ylim([0 1.1])

subplot(2,1,2)
plot(f, faz, 'r', 'LineWidth', 1.5); grid on; hold on
plot(fc, -90, 'bo', 'MarkerFaceColor', 'b')
text(fc+100, -78, 'f_c = 1300 Hz, -90^o')
xlabel('Frekans (Hz)'); ylabel('Faz (derece)')
title('Faz Cevabı'); ylim([-180 0])
