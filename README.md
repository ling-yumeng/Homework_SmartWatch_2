# Smart Watch (Ver 2)

KiCAD Project is located in `./KiCad`.  
Universal Design Sources (Such as Module Layout) can be found at `./Design Sources`.

## Libraries Added

 - Nucleo L476RG Baseboard (for HAT Design)

## Ref Files

### L476RG

Mechanical Size: [ref/canvas.png](ref/canvas.png)

![Mechanical Size Image](ref/canvas.png)

Data Sheet: [ref/um1724-stm32-nucleo64-boards-mb1136-stmicroelectronics.pdf](ref/um1724-stm32-nucleo64-boards-mb1136-stmicroelectronics.pdf)

### GD5F1GQ4xBxIG (SPI NAND Flash)

Data Sheet: [ref/GD5F1GQ4xBxIG.pdf](ref/GD5F1GQ4xBxIG.pdf)

### ADS1015 (ADC Converter)

Data Sheet: [ref/ads1015.pdf](ref/ads1015.pdf)

### DS1621 (Temperature Sensor)

Data Sheet: [ref/DS1621.pdf](ref/DS1621.pdf)

### TI BQ27441-G1 (Battery Fuel Gauge)

Data Sheet: [ref/bq27441-g1.pdf](ref/bq27441-g1.pdf)

### Xilinx Artix-7 FPGA A704 FPGA Core Board

Schematic: [ref/FPGA Core Board/Xilinx Artix-7 FPGA A704/sch/XILINX ARTIX-7 FPGA A704 V10 Schematics.pdf](ref/FPGA Core Board/Xilinx Artix-7 FPGA A704/sch/XILINX ARTIX-7 FPGA A704 V10 Schematics.pdf)

Other Docs: [ref/FPGA Core Board/Xilinx Artix-7 FPGA A704/docs](ref/FPGA Core Board/Xilinx Artix-7 FPGA A704/docs)

## Dependency

I2C Controller: [https://github.com/Nainikas/I2C-in-verilog](https://github.com/Nainikas/I2C-in-verilog)  
    Submodule: 'FPGA/Light_Model/deps/I2C-in-verilog'（ssh://github.com/Nainikas/I2C-in-verilog.git）
    

