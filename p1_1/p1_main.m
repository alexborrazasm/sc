clear;
close all;
hold off;

N = 10^6 * 6;
legendEntries = {};
max_vector = 18;

% Flags de configuración
show_teorico = true;
gray = true;

% Modulaciones
show_4PAM = true;
show_BPSK = true;
show_QPSK = true;
show_16QAM = true;
show_64QAM = true;

% FIN flags

% 4-PAM
if show_4PAM
    if gray == false
        simb_mod = [-3, -1, 1, 3];
    else
        simb_mod = [-3, -1, 3, 1];
    end
    ebn0db_max = 14;
    style = "ro-";
    name = "4-PAM";
    disp(name);
    legendEntries{end+1} = name;
    p1_modulador;
    drawnow();
    hold on;
    if show_teorico
        MOD = 0;
        name = "4-PAM_t";
        disp(name);
        legendEntries{end+1} = name;
        style = "ro--";
        p1_ber_teorico;
        drawnow();
        hold on;
    end
end

% BPSK
if show_BPSK
    ebn0db_max = 10;
    simb_mod = [-1, 1];
    style = "bo-";
    name = "BPSK";
    disp(name);
    legendEntries{end+1} = name;
    p1_modulador;
    drawnow();
    hold on;
    if show_teorico
        MOD = 1;
        name = "BPSK_t";
        disp(name);
        legendEntries{end+1} = name;
        style = "bo--";
        p1_ber_teorico;
        drawnow();
        hold on;
    end
end

% QPSK
if show_QPSK
    if gray == false
        simb_mod = [1 j -1 -j];
    else
        simb_mod = [1 j -j -1];
    end
    ebn0db_max = 10;
    style = "mo-";
    name = "QPSK";
    disp(name);
    legendEntries{end+1} = name;
    p1_modulador;
    drawnow();
    hold on;
    if show_teorico
        MOD = 2;
        name = "QPSK_t";
        disp(name);
        legendEntries{end+1} = name;
        style = "mo--";
        p1_ber_teorico;
        drawnow();
        hold on;
    end
end

% 16-QAM
if show_16QAM
    if gray == false
        simb_mod = qammod(0:15, 16, "bin"); % 0:16-1
    else
        simb_mod = qammod(0:15, 16, "gray"); % 0:16-1
    end
    ebn0db_max = 14;
    style = "go-";
    name = "16-QAM";
    disp(name);
    legendEntries{end+1} = name;
    p1_modulador;
    drawnow();
    hold on;
    if show_teorico
        MOD = 3;
        name = "16-QAM_t";
        disp(name);
        legendEntries{end+1} = name;
        style = "go--";
        p1_ber_teorico;
        drawnow();
        hold on;
    end
end

% 64-QAM
if show_64QAM
    if gray == false
        simb_mod = qammod(0:63, 64, "bin"); % 0:64-1
    else
        simb_mod = qammod(0:63, 64, "gray"); % 0:64-1
    end
    ebn0db_max = max_vector;
    style = "co-";
    name = "64-QAM";
    disp(name);
    legendEntries{end+1} = name;
    p1_modulador;
    drawnow();
    hold on;
    if show_teorico
        MOD = 3;
        name = "64-QAM_t";
        disp(name);
        legendEntries{end+1} = name;
        style = "co--";
        p1_ber_teorico;
        drawnow();
        hold on;
    end
end