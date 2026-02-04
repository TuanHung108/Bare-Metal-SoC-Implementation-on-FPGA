# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /home/hung/Documents/workingspace/labs/lab4/lab4platform/platform.tcl
# 
# OR launch xsct and run below command.
# source /home/hung/Documents/workingspace/labs/lab4/lab4platform/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {lab4platform}\
-hw {/home/hung/Documents/workingspace/labs/lab4/system_wrapper.xsa}\
-out {/home/hung/Documents/workingspace/labs/lab4}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {empty_application}
platform generate -domains 
platform active {lab4platform}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
domain active {zynq_fsbl}
bsp reload
bsp reload
domain active {standalone_ps7_cortexa9_0}
bsp reload
bsp reload
platform generate
