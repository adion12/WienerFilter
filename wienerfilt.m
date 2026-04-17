function y = wienerfilt(x, vad, fs, alpha_dd, alpha_vv, beta)

L   = round(25e-3 * fs);
hop = round(L / 2);
win = hann(L, 'periodic');

Svv = zeros(L, 1);
Svv_prev = zeros(L, 1);

frames  = buffer(x, L, hop, 'nodelay');
nFrames = size(frames, 2);

outLen = (nFrames - 1) * hop + L;
y      = zeros(outLen, 1); 
Y_prev = zeros(L, 1); 
%test
for k = 1:nFrames
    frame = frames(:, k) .* win;
    X     = fft(frame, L);

    if ~vad((k-1)*hop + 1)
        Svv_inst = abs(X).^2 / L;
        Svv = alpha_vv * Svv_prev + (1 - alpha_vv) * Svv_inst;
        Svv_prev = Svv;
    end

    if ~all(Svv == 0)
        Sxx = abs(X).^2 / L;
        SNR_inst = Sxx ./ Svv;
        SNR_prev = abs(Y_prev).^2 ./ (L * Svv);
        SNR_dd   = alpha_dd * SNR_prev + (1 - alpha_dd) * max(SNR_inst - 1, 0);
        H = max(SNR_dd ./ (SNR_dd + 1), beta);
        Y      = H .* X;
        Y_prev = Y;
        filtered = real(ifft(Y));
        start_idx = (k-1) * hop + 1;
        end_idx   = start_idx + L - 1;
        y(start_idx:end_idx) = y(start_idx:end_idx) + filtered;
    end
end

y = y(1:length(x));

end