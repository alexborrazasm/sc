M = length(simb_mod);


ber_teorico = zeros(1, max_vector+1);

for ii = 0:ebn0db_max
    ebn0db = ii;
   
    ebn0 = 10^(ebn0db/10);

    switch MOD
        case 0    % 4PAM
            formula_pe = (M-1)/M * erfc(sqrt((3*log2(M))/((M^2)-1)*ebn0));
        case 1    % BPSK
            formula_pe = 1/2*erfc(sqrt(ebn0));
        case 2    % QPSK
            formula_pe = erfc(sqrt(ebn0));
        otherwise % QAM
            formula_pe = 2*((sqrt(M)-1)/sqrt(M))*erfc(sqrt((3*log2(M))/(2*(M-1))*ebn0));
    end
    
    ber_teorico(ii+1) = formula_pe/log2(M);
end

% Graficar
semilogy(0:max_vector, ber_teorico, style)

legend(legendEntries);
