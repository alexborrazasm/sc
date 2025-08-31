M = length(simb_mod); % Número de simbolos por modulación
k = log2(M);          % Número de bits por modulación

EMS = mean(abs(simb_mod).^2); % Enerxía media de símbolo
EMB = EMS / k;                % Enerxía media de bit

bits = randn(1, N) > 0;

bits_reshaped = reshape(bits, k, []);

indice_simbolos = bit2int(bits_reshaped, k);

simbolos = simb_mod(indice_simbolos + 1);

ber = zeros(1, max_vector+1);
for ii = 0:ebn0db_max
    ebn0db = ii;
    
    ebn0 = 10^(ebn0db/10);
    
    n0 = EMB / ebn0;
    
    % Ruido
    %ruido = sqrt(n0/2) * (randn(size(simbolos))); % solo real
    ruido = sqrt(n0/2) .* (randn(size(simbolos)) + 1j .* randn(size(simbolos)));

    recibido = simbolos + ruido;
    
    rRep = repmat(recibido, M, 1);
    sRep = repmat(simb_mod.', 1, length(recibido));
    
    % optimizado para non usar o for
    % Calcular distancias absolutas
    distances = abs(rRep - sRep);
    
    % Encontrar índices do mínimo para cada fila
    [~, indices] = min(distances, [], 1);
    
    demodulado = simb_mod(indices);
    
    indice_demodulado = (indices - 1);
    
    % Convertir índices a bits usando int2bit
    bits_recibidos_reshaped = int2bit(indice_demodulado, k);
    
    % Reshape para obter un vector de bits
    bits_recibidos = reshape(bits_recibidos_reshaped, 1, []);
    
    errores = sum(abs(bits_recibidos - bits));
    
    ber(ii+1) = errores/N;
end

% Graficar
semilogy(0:max_vector, ber, style)

legend(legendEntries);
title('BER Performance Comparison');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');