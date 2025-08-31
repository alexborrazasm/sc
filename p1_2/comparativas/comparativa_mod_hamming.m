legendEntries = {};
figure;
set(gcf, 'Name', 'Comparativa Modulaciones');

% Datos código hamming
kc = 4;
n = 7;
Rc = kc/n;
COD = codificacion.hamming;

G = [1 1 1 0 0 0 0;
     1 0 0 1 1 0 0;
     0 1 0 1 0 1 0; 
     1 1 0 1 0 0 1];

H = [1 0 1 0 1 0 1;
     0 1 1 0 0 1 1;
     0 0 0 1 1 1 1];

COD = codificacion.hamming;

% QPSK Hamming(7,4)
% Xa está calculada
style = "go-";
name = "QPSK Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
ber = ber_qpsk_hamming;
graficar_ber;

% 16-QAM Hamming(7,4)
% Xa está calculada
style = "bo-";
name = "16-QAM Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
ber = ber_16qam_hamming;
graficar_ber;

% 4-PAM Hamming(7,4)
simb_mod = [-3, -1, 3, 1];
ebn0db_max = 13;
style = "ro-";
name = "4-PAM Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;

% BPSK Hamming(7,4)
simb_mod = [-1, 1];
ebn0db_max = 10;
ebn0db_max = 10;
style = "mo-";
name = "BPSK Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;

% 64-QAM Hamming(7,4)
simb_mod = qammod(0:63, 64, "gray");
ebn0db_max = 18;
style = "co-";
name = "64-QAM Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;