M = length(simb_mod); % Número de simbolos por modulación
k = log2(M);          % Número de bits por modulación

EMS = mean(abs(simb_mod).^2); % Enerxía media de símbolo
EMB = EMS / k;                % Enerxía media de bit
EMEB = EMB * 1/Rc;            % Enerxía media efectiva de bit
%EMEB = EMB;

% Xerar os bits
bits = randn(1, N) > 0;

% Codificar
switch COD
    case codificacion.repeticion
        bits_codificados = repmat(bits, R, 1);
        bits_codificados = reshape(bits_codificados, 1, []);
    case codificacion.hamming
        palabras_fonte = reshape(bits, kc,[]).';
        palabras_codigo = mod(palabras_fonte * G, 2); % binario
        bits_codificados = reshape(palabras_codigo', 1, []);
    case codificacion.convolucional
        bits_codificados = convenc(bits, trellis);
    otherwise
        bits_codificados = bits;
end


% Obter os simbolos
bits_reshaped = reshape(bits_codificados, [], k);
indice_simbolos = bi2de(bits_reshaped);
simbolos = simb_mod(indice_simbolos + 1);

ber = zeros(1, max_vector + 1);
sRep = repmat(simb_mod.', 1, size(simbolos, 2));
for ii = 0:ebn0db_max
    ebn0db = ii;
    n0 = EMEB/10^(ebn0db/10);
    
    % Ruido canle AWGN
    ruido = sqrt(n0/2) .* (randn(size(simbolos)) + 1j .* randn(size(simbolos)));

    recibido = simbolos + ruido;
    
    % Demodulación
    rRep = repmat(recibido, M, 1);
    
    % Calcular distancias absolutas
    distances = abs(rRep - sRep);
    
    % Encontrar índices do mínimo para cada fila
    [~,idx]=min(distances);
    indice_demodulado = idx-1;

    % Convertir índices a bits usando int2bit
    bits_recibidos_reshaped = de2bi(indice_demodulado);
    
    % Reshape para obter un vector de bits
    bits_demod = reshape(bits_recibidos_reshaped, 1, []);
    
    % Decodificación
    switch COD
        case codificacion.repeticion
            bits_demod_repetidos = reshape(bits_demod, R, []);
            suma_columnas = sum(bits_demod_repetidos, 1);
            bits_decodificados = suma_columnas >= (R / 2);
        case codificacion.hamming
            palabras_recibidas = reshape(bits_demod, n, [])'; % fila = palabra
            sindromes = mod(palabras_recibidas * H', 2);
                sindromesDec = bi2de(sindromes, 'right-msb')';
            for row = 1:length(palabras_recibidas)
                sindrome = sindromesDec(row);
                if sindrome > 0 % coreximos
                  palabras_recibidas(row, sindrome) = mod(palabras_recibidas(row, sindrome) + 1, 2);
                end
            end
            bits_decodificados = palabras_recibidas(:, [3, 5, 6, 7]);
            bits_decodificados = reshape(bits_decodificados', 1, []);
        case codificacion.convolucional
            bits_decodificados = vitdec(bits_demod, trellis, n * 5, "trunc", "hard");
        otherwise
            bits_decodificados = bits_demod;
    end

    errores = sum(abs(bits - bits_decodificados));
    
    ber(ii+1) = errores/N;
end