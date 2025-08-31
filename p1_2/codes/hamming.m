legendEntries = {};
figure;
set(gcf, 'Name', 'Hamming (7,4)');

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

% QPSK sin codificación 
% Xa está precalculada
style = "mo-";
name = "QPSK";
disp(name);
legendEntries{end+1} = name;
ber = ber_QPSK;
graficar_ber;

% 16-QAM sin codificación
% Xa está precalculada
style = "co-";
name = "16-QAM";
disp(name);
legendEntries{end+1} = name;
ber = ber_16QAM;
graficar_ber;

% QPSK con codificación
simb_mod = [1 j -j -1]; 
ebn0db_max = 10;
style = "mo--";
name = "QPSK Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
modulador;
ber_qpsk_hamming = ber;
graficar_ber;

% 16-QAM Con codificación
simb_mod = qammod(0:15, 16, "gray"); % 0:16-1
ebn0db_max = 13;
style = "co--";
name = "16-QAM Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
modulador;
ber_16qam_hamming = ber;
graficar_ber;