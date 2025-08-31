legendEntries = {};
figure;
set(gcf, 'Name', 'Comparativa Codigos QPSK');

% QPSK sin codificación
% Xa está precalculada
style = "mo--";
name = "QPSK";
disp(name);
legendEntries{end+1} = name;
ber = ber_QPSK;
graficar_ber;

% QPSK quintuple repetición
% Xa está calculada
style = "bo-";
name = "QPSK 5-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
ber = ber_qpsk_5rep;
graficar_ber;

% QPSK Hamming(7,4)
% Xa está calculada
style = "go-";
name = "QPSK Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
ber = ber_qpsk_hamming;
graficar_ber;

% QPSK convolucional G = [7 5 6]
% Xa está calculada
style = "ro-";
name = "QPSK Conv [7 5 6]";
disp(name);
legendEntries{end+1} = name;
ber = ber_qpsk_conv_756;
graficar_ber;

% QPSK convolucional G = [57 67 45]
% Xa está calculada
style = "co-";
name = "QPSK Conv [57 67 45]";
disp(name);
legendEntries{end+1} = name;
ber = ber_qpsk_conv_57_67_45;
graficar_ber;