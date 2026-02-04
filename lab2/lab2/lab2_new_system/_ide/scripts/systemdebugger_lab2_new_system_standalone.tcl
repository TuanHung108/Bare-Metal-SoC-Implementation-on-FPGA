# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /home/hung/Documents/workingspace/labs/lab2/lab2/lab2_new_system/_ide/scripts/systemdebugger_lab2_new_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source /home/hung/Documents/workingspace/labs/lab2/lab2/lab2_new_system/_ide/scripts/systemdebugger_lab2_new_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Xilinx HW-FTDI-TEST FT2232H 1234-tulA" && level==0 && jtag_device_ctx=="jsn-HW-FTDI-TEST FT2232H-1234-tulA-23727093-0"}
fpga -file /home/hung/Documents/workingspace/labs/lab2/lab2/lab2_new/_ide/bitstream/system_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /home/hung/Documents/workingspace/labs/lab2/lab2/system_wrapper/export/system_wrapper/hw/system_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /home/hung/Documents/workingspace/labs/lab2/lab2/lab2_new/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /home/hung/Documents/workingspace/labs/lab2/lab2/lab2_new/Debug/lab2_new.elf
configparams force-mem-access 0
bpadd -addr &main
