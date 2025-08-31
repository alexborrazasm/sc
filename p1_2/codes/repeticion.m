legendEntries = {};
figure;
set(gcf, 'Name', 'Repetición');

% QPSK
simb_mod = [1 j -j -1];

% QPSK sin codificación
% Xa está precalculada
style = "mo-";
name = "QPSK";
disp(name);
legendEntries{end+1} = name;
ber = ber_QPSK;
graficar_ber;

% QPSK triple repetición
ebn0db_max = 12;
R = 3;
Rc = 1/R;
COD = codificacion.repeticion;
style = "ro-";
name = "QPSK 3-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;

% QPSK quintuple repetición
ebn0db_max = 12;
R = 5;
Rc = 1/R;
COD = codificacion.repeticion;
style = "bo-";
name = "QPSK 5-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
modulador;
ber_qpsk_5rep = ber;
graficar_ber;

% 16-QAM
simb_mod = qammod(0:15, 16, 'gray');

% 16-QAM sin codificación
% Xa está precalculada
style = "mo--";
name = "16-QAM";
disp(name);
legendEntries{end+1} = name;
ber = ber_16QAM;
graficar_ber;

% 16-QAM triple repetición
ebn0db_max = 14;
R = 3;
Rc = 1/R;
COD = codificacion.repeticion;
style = "ro--";
name = "16-QAM 3-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;

% 16-QAM quintuple repetición
ebn0db_max = 14;
R = 5;
Rc = 1/R;
COD = codificacion.repeticion;
style = "bo--";
name = "16-QAM 5-REPETICIÓN";
disp(name);
legendEntries{end+1} = name;
modulador;
ber_16qam_5rep = ber;
graficar_ber;