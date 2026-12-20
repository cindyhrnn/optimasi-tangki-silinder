%% OPTIMASI TANGKI SILINDER TERTUTUP (V = 1 m^3)
%  Tugas Pemrosesan Sinyal dan Optimisasi Kelas B
%  Firismanda Cindy Hurun Aini (5009231097)
%  Olivia Apriliane Toim (5009231157)
clc; clear; close all;

V  = 1;                              % volume tangki [m^3]
A  = @(r) 2*pi*r.^2 + 2*V./r;        % luas permukaan [m^2]
lb = 0.1;  ub = 2;                   % batas jari-jari [m]

%% 1. Solusi analitik (acuan)
r_an = (V/(2*pi))^(1/3);
h_an = V/(pi*r_an^2);
A_an = A(r_an);

%% 2. Metode numerik: fminbnd
tic;
[r_num, A_num, ~, info] = fminbnd(A, lb, ub);
t_num = toc;
h_num = V/(pi*r_num^2);

%% 3. Genetic Algorithm
N = 50;  G = 100;                    % populasi dan generasi
tic;
[r_ga, A_ga, riw] = ga_manual(A, lb, ub, N, G, 1);
t_ga = toc;
h_ga = V/(pi*r_ga^2);

%% 4. Tabel perbandingan
b = '%-18s %12.6f %12.6f %12.6f\n';
fprintf('%-18s %12s %12s %12s\n','Parameter','Analitik','fminbnd','GA');
fprintf(b, 'Jari-jari r (m)', r_an, r_num, r_ga);
fprintf(b, 'Tinggi h (m)',    h_an, h_num, h_ga);
fprintf(b, 'Luas A (m^2)',    A_an, A_num, A_ga);
fprintf(b, 'Volume V (m^3)',  pi*r_an^2*h_an, pi*r_num^2*h_num, pi*r_ga^2*h_ga);
fprintf('%-18s %12s %12.2e %12.2e\n', 'Selisih r (%)', '-', ...
        100*abs(r_num-r_an)/r_an, 100*abs(r_ga-r_an)/r_an);
fprintf('%-18s %12s %12d %12d\n', 'Evaluasi fungsi', '-', info.funcCount, N*(G+1));
fprintf('%-18s %12s %12.5f %12.5f\n', 'Waktu (detik)', '-', t_num, t_ga);

%% 5. Uji konsistensi GA: 30 run dengan seed berbeda
R = zeros(30,1);  F = R;  H = zeros(G+1,30);
for s = 1:30
    [R(s), F(s), H(:,s)] = ga_manual(A, lb, ub, N, G, s);
end
fprintf('\nGA 30 run\n');
fprintf('A terbaik %.8f | rata-rata %.8f | terburuk %.8f | std %.2e\n', ...
        min(F), mean(F), max(F), std(F));
fprintf('r rata-rata %.6f | std %.2e\n', mean(R), std(R));

%% 6. Grafik
figure;
r = linspace(lb, ub, 500);
plot(r, A(r), 'LineWidth', 2); hold on;
plot(r_an,  A_an,  'ks', 'MarkerSize', 12, 'LineWidth', 1.5);
plot(r_num, A_num, 'ro', 'MarkerFaceColor', 'r');
plot(r_ga,  A_ga,  'gx', 'MarkerSize', 12, 'LineWidth', 2);
xlabel('Jari-jari r (m)'); ylabel('Luas A (m^2)'); grid on;
title('Luas permukaan tangki terhadap jari-jari');
legend('A(r)', 'Analitik', 'fminbnd', 'GA', 'Location', 'north');

figure;
plot(0:G, riw, 'LineWidth', 2); grid on;
xlabel('Generasi'); ylabel('Luas terbaik (m^2)');
title('Konvergensi GA (seed 1)');

%% 7. Pembanding opsional: fungsi ga dari Global Optimization Toolbox
if exist('ga','file')
    opts = optimoptions('ga', 'PopulationSize', 50, 'MaxGenerations', 100, ...
                        'FunctionTolerance', 1e-8, 'Display', 'off');
    rng(1);
    [r_tb, A_tb] = ga(A, 1, [], [], [], [], lb, ub, [], opts);
    fprintf('\nToolbox ga: r = %.6f m, h = %.6f m, A = %.6f m^2\n', ...
            r_tb, V/(pi*r_tb^2), A_tb);
end
