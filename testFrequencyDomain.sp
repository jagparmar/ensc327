.control
tran 1u 2 # Run a transient (time-domain) simulation for two seconds, with 1us steps
plot V(n_out) # Plot the voltage of the “n_out” node over time
set specwindow=blackman
psd 10 V(n_out) # Find the power-spectral density of the n_out voltage with 10 averages
plot V(n_out) # Plot the PSD in linear units.
plot 10*log10(V(n_out)/0.001) # Plot the PSD in dBm
.endc
