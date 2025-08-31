clear;
close all;

addpath('codes');
addpath('comparativas');

N = 10^6 * 6; % multiplo 2 4 e 6

if mod(N, 2) ~= 0 || mod(N, 4) ~= 0 || mod(N, 6) ~= 0
    error('O número de bits N debe ser múltiplo de 2, 4 e 6. Aborting...');
end

max_vector = 20;

fprintf('Precalculando QPSK...\n');
simb_mod = [1 j -j -1];
ebn0db_max = 10;
Rc = 1;
COD = codificacion.nada;
modulador;
ber_QPSK = ber;

fprintf('Precalculando 16-QAM...\n');
simb_mod = qammod(0:15, 16, "gray"); % 0:16-1
ebn0db_max = 14;
Rc = 1;
COD = codificacion.nada;
modulador;
ber_16QAM = ber;

repeticion;

hamming;

convolucional_756;

convolucional_356;

convolucional_57_67_45;

comparativa_cod_qpsk;

clearvars -except  ber_16QAM ber_16qam_hamming ber_16qam_conv_756 ... 
                   ber_16qam_conv_57_67_45 ber_16qam_5rep ber_qpsk_hamming ...
                   max_vector N

comparativa_cod_16qam;

clearvars -except ber_16qam_hamming ber_qpsk_hamming max_vector N
comparativa_mod_hamming;
