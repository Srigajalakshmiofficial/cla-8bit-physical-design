#========================================================
# SDC for cla_8bit - BEST CASE (FAST CORNER)
#========================================================

# Create virtual clock
create_clock -name VCLK -period 2.0

# Input delay (small delay in best case)
set_input_delay 0.10 -clock VCLK [get_ports {A[*] B[*] Cin}]

# Output delay (small delay in best case)
set_output_delay 0.10 -clock VCLK [get_ports {Sum[*] Cout}]

# Set transition (best case: good driver => low transition)
set_input_transition 0.05 [get_ports {A[*] B[*] Cin}]

# Set load (best case: low load)
set_load 0.05 [get_ports {Sum[*] Cout}]
#========================================================
# SDC for cla_8bit - WORST CASE (SLOW CORNER)
#========================================================

# Create virtual clock
create_clock -name VCLK -period 10.0

# Input delay (large delay in worst case)
set_input_delay 2.00 -clock VCLK [get_ports {A[*] B[*] Cin}]

# Output delay (large delay in worst case)
set_output_delay 2.00 -clock VCLK [get_ports {Sum[*] Cout}]

# Set transition (worst case: weak driver => high transition)
set_input_transition 0.50 [get_ports {A[*] B[*] Cin}]

# Set load (worst case: high load)
set_load 0.30 [get_ports {Sum[*] Cout}]

