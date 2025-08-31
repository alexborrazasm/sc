% Parámetros xenerais
k = 1;
n = 3;
M = 6;

maxD = 0;
bestG = [];

% Calcular el valor máximo en decimal con M bits
max_bin_dec = 2^M - 1;
octal_str = dec2base(max_bin_dec, 8);
max_decimal = str2double(octal_str);
maxVal = max_decimal;

% Crear todas las combinaciones
[g1, g2, g3] = ndgrid(1:maxVal, 1:maxVal, 1:maxVal);
codeList = [g1(:), g2(:), g3(:)];

% Filtrar combinaciones simétricas (G1 <= G2)
codeList = codeList(codeList(:,1) <= codeList(:,2), :);

fprintf("\n🔍 Probando M = %d con %d combinacións...\n", ...
    M, size(codeList, 1));

for i = 1:size(codeList, 1)
    G = codeList(i, :);
    dFree = 0;

    try
        trellis = poly2trellis(M, G);
        ds = distspec(trellis, 2^k);
        dFree = ds.dfree;
        
        if dFree > maxD
            maxD = dFree;
            bestG = G;
            fprintf("↪ Novo máximo: d_free = %d con G = [%d %d %d](8)\n", ...
                dFree, G(1), G(2), G(3));
        end
    catch
        % Saltar combinacións inválidas silenciosamente
        continue
    end
end


% Resumen
fprintf("\n📊 Resumo final:\n");

if isempty(bestG)
    fprintf("M = %d → ❌ Sen combinación válida\n", M);
else
    fprintf("M = %d → ✅ G = [%d %d %d](8), d_free = %d\n", ...
        M, bestG(1), bestG(2), bestG(3), maxD);
end