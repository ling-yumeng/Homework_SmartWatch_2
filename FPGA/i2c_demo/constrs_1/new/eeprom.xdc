############## NET - IOSTANDARD ##################
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
#############SPI Configurate Setting##################
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design] 
set_property CONFIG_MODE SPIx4 [current_design] 
set_property BITSTREAM.CONFIG.CONFIGRATE 50 [current_design] 
############## clock and reset define##################
create_clock -period 20 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports {CLK}]
set_property PACKAGE_PIN Y18 [get_ports {CLK}]

set_property IOSTANDARD LVCMOS33 [get_ports {RSTn}]
set_property PACKAGE_PIN F20 [get_ports {RSTn}]

#set_property PACKAGE_PIN F19 [get_ports {led[0]}]
#set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]

#set_property PACKAGE_PIN E21 [get_ports {led[1]}]
#set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]

#set_property PACKAGE_PIN D20 [get_ports {led[2]}]
#set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]

#set_property PACKAGE_PIN C20 [get_ports {led[3]}]
#set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]
############## key define##################
#key1
set_property PACKAGE_PIN M13 [get_ports {key1}]
set_property IOSTANDARD LVCMOS33 [get_ports {key1}]
#key2
set_property PACKAGE_PIN K14 [get_ports {key2}]
set_property IOSTANDARD LVCMOS33 [get_ports {key2}]
#key3
set_property PACKAGE_PIN K13 [get_ports {key3}]
set_property IOSTANDARD LVCMOS33 [get_ports {key3}]
############## eeprom define##################
set_property IOSTANDARD LVCMOS33 [get_ports i2c_scl]
set_property PACKAGE_PIN N18 [get_ports i2c_scl]

set_property IOSTANDARD LVCMOS33 [get_ports i2c_sda]
set_property PACKAGE_PIN N19 [get_ports i2c_sda]

############## ADS1015 PIN DEFINE ##################
#set_property PACKAGE_PIN F16 [get_ports {adc_scl}]
#set_property PACKAGE_PIN F18 [get_ports {adc_sda}]
#set_property PACKAGE_PIN E19 [get_ports {adc_addr}]
#set_property PACKAGE_PIN D17 [get_ports {adc_alert}]
#set_property IOSTANDARD LVCMOS33 [get_ports {adc_scl}]
#set_property IOSTANDARD LVCMOS33 [get_ports {adc_sda}]
#set_property IOSTANDARD LVCMOS33 [get_ports {adc_addr}]
#set_property IOSTANDARD LVCMOS33 [get_ports {adc_alert}]

############# 7seg digital tube ###########################
# Digital
set_property PACKAGE_PIN J5 [get_ports {digitaltube_out[0]}]
set_property PACKAGE_PIN M3 [get_ports {digitaltube_out[1]}]
set_property PACKAGE_PIN J6 [get_ports {digitaltube_out[2]}]
set_property PACKAGE_PIN H5 [get_ports {digitaltube_out[3]}]
set_property PACKAGE_PIN G4 [get_ports {digitaltube_out[4]}]
set_property PACKAGE_PIN K6 [get_ports {digitaltube_out[5]}]
set_property PACKAGE_PIN K3 [get_ports {digitaltube_out[6]}]
set_property PACKAGE_PIN H4 [get_ports {digitaltube_out[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_out[7]}]
# Select
set_property PACKAGE_PIN M2 [get_ports {digitaltube_enablement[0]}]
set_property PACKAGE_PIN N4 [get_ports {digitaltube_enablement[1]}]
set_property PACKAGE_PIN L5 [get_ports {digitaltube_enablement[2]}]
set_property PACKAGE_PIN L4 [get_ports {digitaltube_enablement[3]}]
set_property PACKAGE_PIN M16 [get_ports {digitaltube_enablement[4]}]
set_property PACKAGE_PIN M17 [get_ports {digitaltube_enablement[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {digitaltube_enablement[5]}]
