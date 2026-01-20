ENSC 327 - Lab 1 Part 1
* Definition of the custom adder block from the lab manual
.subckt lab_ideal_adder add_in1 add_in2 add_out
    B_add add_out 0 v=v(add_in1)+v(add_in2)
.ends

* --- Circuit Description ---
* V_dc: 2V DC signal
V_dc n_dc 0 DC 10V

* V_sin: 2V peak-to-peak sine wave (Amplitude = 1V) at carrier frequency
* SINE(offset amplitude frequency)
V_sin n_sin 0 SINE(0 1 196k)

* X1: Instance of the ideal adder to combine DC and Sine
X1 n_dc n_sin n_out lab_ideal_adder

* Load resistor (required for simulation stability)
R_load n_out 0 1k

* --- Simulation Parameters ---
* Step size: 1/100 of period (1/31k * 0.01 = 3.22e-7)
* Duration: 100 times period (1/31k * 100 = 3.22e-3)
.tran 5.10e-8 5.10e-4

.control
    run
    
    * (b) Plot Time Domain
    plot v(n_out) title 'Part 1: Time Domain (10V DC + Sine)'
    
    * (c) Frequency Domain Analysis
    set specwindow=blackman
    psd 10 v(n_out)
    
    * Plot PSD in dBm (using 1mW reference)
    * Note: PSD result is V^2/Hz. 
  * plot 10*log10(v(n_out)/0.001) title 'Part 1: Frequency Domain (PSD in dBm)'
   plot v(n_out) xl 0 0.25meg title 'Part 1: Frequency Domain (0-1MHz)'
    
* (e) Average Power Calculation
    * For a signal v(t) = Vdc + A*sin(wt), Power = Vdc^2 + (A^2 / 2)
    * Here: 2^2 + (1^2 / 2) = 4 + 0.5 = 4.5W
    echo "Calculated Average Power (Theoretical): 4.5 Watts"
.endc

.end
