modelName = "ELG_4176_Project"; 
snr_values = 0:1:10; 
scaling_parameter_db = 3; 
scaling_parameter = sqrt(10^(scaling_parameter_db/10)/2);
linear_snr_values = 10.^(snr_values./10);
linear_snr_values_rayleigh = (2*scaling_parameter^2).*linear_snr_values;
sim_Array(1:length(snr_values)) = Simulink.SimulationInput(modelName);
for i = 1:length(snr_values)
    sim_Array(i) = sim_Array(i).setVariable('scaling_paramter_db',scaling_parameter_db);
    sim_Array(i) = sim_Array(i).setVariable('snr_value',snr_values(i));
    sim_Array(i) = sim_Array(i).setVariable('StopTime','100');
end

out = sim(sim_Array);

QPSK_BER = zeros(1,length(snr_values));  
QPSK_BER_AWGN_Only = zeros(1,length(snr_values));  

for j = 1:length(snr_values)
QPSK_BER(j) = out(j).QPSK_BER.Data(end,1); 
QPSK_BER_AWGN_Only(j) = out(j).QPSK_BER_AWGN_Only.Data(end,1);
end

theoretical_expression_rayl = 0.5*(1-sqrt(linear_snr_values_rayleigh./(1+linear_snr_values_rayleigh)));
theoretical_expression_awgn_only = 0.5*erfc(sqrt(linear_snr_values));

figure(1); 
semilogy(snr_values,QPSK_BER,"LineWidth",2); 
hold on; 
semilogy(snr_values,theoretical_expression_rayl,"LineWidth",2);
semilogy(snr_values,QPSK_BER_AWGN_Only,"LineWidth",2);
semilogy(snr_values,theoretical_expression_awgn_only,"LineWidth",2);
hold off;
title("BER vs SNR for QPSK with AWGN channel and Rayleigh fading (\sigma = " + scaling_parameter + ")"); 
xlabel("SNR [dB]"); 
ylabel("BER");
legend(["Simulated QPSK BER with AWGN + Rayleigh Fading","Theoretical QPSK BER with AWGN + Rayleigh Fading","Simulated QPSK BER with AWGN Only","Theoretical QPSK BER with AWGN Only"]);