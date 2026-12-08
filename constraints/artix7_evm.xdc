## Clock & Control Inputs
set_property PACKAGE_PIN N11 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

set_property PACKAGE_PIN K13 [get_ports vote_enable]
set_property IOSTANDARD LVCMOS33 [get_ports vote_enable]

set_property PACKAGE_PIN L14 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## Candidate Push Buttons
set_property PACKAGE_PIN M12 [get_ports {candidate_btn[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {candidate_btn[0]}]

set_property PACKAGE_PIN L13 [get_ports {candidate_btn[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {candidate_btn[1]}]

set_property PACKAGE_PIN M14 [get_ports {candidate_btn[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {candidate_btn[2]}]

## 7-Segment Digit Selects
set_property PACKAGE_PIN F2 [get_ports {digit[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[0]}]

set_property PACKAGE_PIN E1 [get_ports {digit[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[1]}]

set_property PACKAGE_PIN G5 [get_ports {digit[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[2]}]

set_property PACKAGE_PIN G4 [get_ports {digit[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digit[3]}]

## 7-Segment Cathode Outputs
set_property PACKAGE_PIN G2 [get_ports {Seven_Seg[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[0]}]

set_property PACKAGE_PIN G1 [get_ports {Seven_Seg[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[1]}]

set_property PACKAGE_PIN H5 [get_ports {Seven_Seg[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[2]}]

set_property PACKAGE_PIN H4 [get_ports {Seven_Seg[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[3]}]

set_property PACKAGE_PIN J5 [get_ports {Seven_Seg[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[4]}]

set_property PACKAGE_PIN J4 [get_ports {Seven_Seg[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[5]}]

set_property PACKAGE_PIN H2 [get_ports {Seven_Seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[6]}]

set_property PACKAGE_PIN H1 [get_ports {Seven_Seg[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {Seven_Seg[7]}]
