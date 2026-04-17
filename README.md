wienerfilt.m is a MATLAB function for denoising mono signal x, given a VAD signal (both of same length). The alpha_dd and alpha_vv parameters are the feedback gains in the one-pole LPFs for Wiener filter and noise PSD respectively. The final parameter beta is a small floor value to prevent frequency bins from being too close to 0.

The WienerFilter.pdf details the theory and evaluation for the function.

demo.m is a MATLAB script to shortly test the wienerfilt function on a speech utterance mixed with brown-ish noise (mimicking fan-noise) at around 0dBSNR. Individual levels of speech and noise are around -31dBFS.
