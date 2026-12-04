modelName = "ELG_4176_Project"; 
snr_values = 0:1:20; 
scaling_parameter = 10*log10(10); 
sim_Array(1:length(snr_values)) = Simulink.SimulationInput(modelName);
for i = 1:length(snr_values)
    sim_Array(i) = sim_Array(i).setVariable('scaling_paramter',scaling_parameter);
    sim_Array(i) = sim_Array(i).setVariable('snr_value',snr_values(i));
    sim_Array(i) = sim_Array(i).setVariable('StopTime','100');
end

out = sim(sim_Array);

QPSK_SER = zeros(1,length(snr_values)); 

for j = 1:length(snr_values)
QPSK_SER(j) = out(j).QPSK_SER.Data(end,1); 
end

for k = 1:length(QPSK_SER)
    QPSK_BER(k) = QPSK_SER(k)/2; 
end

figure(1); 
plot(snr_values,QPSK_BER); 
title("BER vs SNR for QPSK with AWGN channel and Rayleigh fading (\sigma = " + 10^(scaling_parameter/10) + ")"); 
xlabel("SNR [dB]"); 
ylabel("BER");