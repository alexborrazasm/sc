legendEntries = {};
figure;
set(gcf, 'Name', 'Convolucional [3 5 6]');

G = [3 5 6];
kc = 1;
n = length(G);
trellis = poly2trellis(3, G);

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
ebn0db_max = 9;
Rc = kc/n;
COD = codificacion.convolucional;
style = "mo--";
name = "QPSK conv [3 5 6]";
disp(name);
legendEntries{end+1} = name;
modulador;
graficar_ber;

% 16-QAM con codificación
simb_mod = qammod(0:15, 16, "gray"); % 0:16-1
ebn0db_max = 12;
Rc = kc/n;
COD = codificacion.convolucional;
% Estilo
style = "co--";
name = "16-QAM conv [3 5 6]";
disp(name);
legendEntries{end+1} = name;
% Simulación
modulador;
graficar_ber;