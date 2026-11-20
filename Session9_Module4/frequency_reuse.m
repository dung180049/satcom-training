B = 500e6; % bandwidth available, Hz
% One wide beam using the band once
SINR_wide_dB = 15;
C_wide = B * log2(1 + 10^(SINR_wide_dB/10));
% K spot beams, each reusing the SAME band. Reuse interference lowers each
% beam's SINR a little, but there are now K of them.
K = 20;
SINR_beam_dB = 12;
C_beams = K * B * log2(1 + 10^(SINR_beam_dB/10));
fprintf('Single wide beam : %.1f Gbps\n', C_wide/1e9);
fprintf('%d spot beams : %.1f Gbps\n', K, C_beams/1e9);
fprintf('Capacity gain : %.1fx\n', C_beams/C_wide);