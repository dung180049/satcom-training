CN_dB = 11.44; % carrier-to-noise from your Session 5 link budget
CI_dB = 18; % carrier-to-interference, set by geometry and reuse
CN = 10^(CN_dB/10);
CI = 10^(CI_dB/10);
% Noise and interference add as powers
CNI = 1 / (1/CN + 1/CI);
fprintf('C/N = %.2f dB\n', CN_dB);
fprintf('C/I = %.2f dB\n', CI_dB);
fprintf('C/(N+I) = %.2f dB\n', 10*log10(CNI));
% Sweep extra transmit power. C/N climbs with power, but if the interferer
% scales with you (reuse network), C/I stays fixed, so C/(N+I) hits a wall.
dP = -5:0.5:25;
CN_sw = 10.^((CN_dB + dP)/10);
CNI_sw = 1 ./ (1./CN_sw + 1/CI);
figure;
plot(dP, 10*log10(CN_sw), '--', 'LineWidth',1.3); hold on;
plot(dP, 10*log10(CNI_sw), 'LineWidth',1.6);
yline(CI_dB, ':', 'C/I ceiling');
grid on; xlabel('Extra transmit power (dB)'); ylabel('Ratio (dB)');
legend('C/N (noise only)','C/(N+I)','Location','southeast');
title('Interference sets a ceiling that power cannot beat');
