semilogy(0:max_vector, ber, style);
legend(legendEntries);
title('BER Performance Comparison');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');

drawnow();
hold on;