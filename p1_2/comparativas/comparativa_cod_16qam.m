legendEntries = {};
figure;
set(gcf, 'Name', 'Comparativa Codigos 16-QAM');

% 16-QAM sin codificación
% Xa está precalculada
style = "mo--";
name = "16-QAM";
disp(name);
legendEntries{end+1} = name;
ber = ber_16QAM;
graficar_ber;

% 16-QAM quintuple repetición
% Xa está calculada
ebn0db_max = 14;
style = "bo-";
name = "16-QAM 5-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
ber = ber_16qam_5rep;
graficar_ber;

% 16-QAM Hamming(7,4)
% Xa está calculada
style = "go-";
name = "16-QAM Hamming(7,4)";
disp(name);
legendEntries{end+1} = name;
ber = ber_16qam_hamming;
graficar_ber;

% 16-QAM convolucional G = [7 5 6]
% Xa está calculada
style = "ro-";
name = "16-QAM Conv [7 5 6]";
disp(name);
legendEntries{end+1} = name;
ber = ber_16qam_conv_756;
graficar_ber;

% 16-QAM convolucional G = [57 67 45]
% Xa está calculada
style = "co-";
name = "16-QAM Conv [57 67 45]";
disp(name);
legendEntries{end+1} = name;
ber = ber_16qam_conv_57_67_45;
graficar_ber;