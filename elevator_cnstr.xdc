## Clock Signal
set_property -dict { PACKAGE_PIN E3    IOSTANDARD LVCMOS33 } [get_ports { clk }]; 
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports { clk }];

## ----------------------------------------------------------------------------
## Buttons
## ----------------------------------------------------------------------------
## g_f (Ground Request) - BTND (Button Down) - Pin P18
set_property -dict { PACKAGE_PIN P18   IOSTANDARD LVCMOS33 } [get_ports { g_f }]; 

## f_f (First Floor Request) - BTNC (Button Center) - Pin N17
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports { f_f }]; 

## s_f (Second Floor Request) - BTNU (Button Up) - Pin M18
set_property -dict { PACKAGE_PIN M18   IOSTANDARD LVCMOS33 } [get_ports { s_f }]; 

## Keep Emergency and Reset on Switches (Recommended)
## emerg_in - SW3
set_property -dict { PACKAGE_PIN R15   IOSTANDARD LVCMOS33 } [get_ports { emerg_in }]; 
## reset - SW15
set_property -dict { PACKAGE_PIN V10   IOSTANDARD LVCMOS33 } [get_ports { reset }];

## LEDs (Outputs)
## emerg_out (Emergency Indicator) - LED17 (Red)
set_property -dict { PACKAGE_PIN N16   IOSTANDARD LVCMOS33 } [get_ports { emerg_out }]; 

## 7-Segment Display (Segments)
set_property -dict { PACKAGE_PIN T10   IOSTANDARD LVCMOS33 } [get_ports { sseg[0] }]; # CA
set_property -dict { PACKAGE_PIN R10   IOSTANDARD LVCMOS33 } [get_ports { sseg[1] }]; # CB
set_property -dict { PACKAGE_PIN K16   IOSTANDARD LVCMOS33 } [get_ports { sseg[2] }]; # CC
set_property -dict { PACKAGE_PIN K13   IOSTANDARD LVCMOS33 } [get_ports { sseg[3] }]; # CD
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports { sseg[4] }]; # CE
set_property -dict { PACKAGE_PIN T11   IOSTANDARD LVCMOS33 } [get_ports { sseg[5] }]; # CF
set_property -dict { PACKAGE_PIN L18   IOSTANDARD LVCMOS33 } [get_ports { sseg[6] }]; # CG
set_property -dict { PACKAGE_PIN H15   IOSTANDARD LVCMOS33 } [get_ports { sseg[7] }]; # DP

## 7-Segment Display (Anodes)
set_property -dict { PACKAGE_PIN J17   IOSTANDARD LVCMOS33 } [get_ports { an[0] }]; 
set_property -dict { PACKAGE_PIN J18   IOSTANDARD LVCMOS33 } [get_ports { an[1] }]; 
set_property -dict { PACKAGE_PIN T9    IOSTANDARD LVCMOS33 } [get_ports { an[2] }]; 
set_property -dict { PACKAGE_PIN J14   IOSTANDARD LVCMOS33 } [get_ports { an[3] }];
## (Additional Anodes for Left Side)
set_property -dict { PACKAGE_PIN P14   IOSTANDARD LVCMOS33 } [get_ports { an[4] }]; 
set_property -dict { PACKAGE_PIN T14   IOSTANDARD LVCMOS33 } [get_ports { an[5] }]; 
set_property -dict { PACKAGE_PIN K2    IOSTANDARD LVCMOS33 } [get_ports { an[6] }]; 
set_property -dict { PACKAGE_PIN U13   IOSTANDARD LVCMOS33 } [get_ports { an[7] }];