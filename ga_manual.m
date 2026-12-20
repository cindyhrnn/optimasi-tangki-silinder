function [r, Amin, riwayat] = ga_manual(A, lb, ub, N, G, seed)
% GA_MANUAL  Genetic Algorithm kode riil untuk satu variabel.
rng(seed);                           % agar hasil bisa diulang
x = lb + (ub-lb)*rand(N,1);          % 1. inisialisasi populasi
f = A(x);                            % 2. evaluasi fitness (luas)
riwayat = zeros(G+1,1);  riwayat(1) = min(f);
for g = 1:G
    [f, id] = sort(f);  x = x(id);   % urut dari luas terkecil
    a = min(ceil(N*rand(N,2)),[],2); % 3. seleksi turnamen, induk 1
    b = min(ceil(N*rand(N,2)),[],2); %    seleksi turnamen, induk 2
    w = rand(N,1);
    y = w.*x(a) + (1-w).*x(b);       % 4. crossover aritmetik
    m = rand(N,1) < 0.2;             % 5. mutasi dengan peluang 0,2
    s = 0.1*(ub-lb)*(1-g/G);         %    langkah mutasi mengecil
    y = y + m.*s.*(2*rand(N,1)-1);
    y = min(max(y,lb),ub);           %    jaga batas jari-jari
    y(1:2) = x(1:2);                 % 6. elitisme: simpan 2 terbaik
    x = y;  f = A(x);
    riwayat(g+1) = min(f);
end
[Amin, k] = min(f);  r = x(k);
end
