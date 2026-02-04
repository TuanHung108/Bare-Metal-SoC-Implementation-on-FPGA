# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct /home/hung/Documents/workingspace/labs/lab2/lab2/system_wrapper/platform.tcl
# 
# OR launch xsct and run below command.
# source /home/hung/Documents/workingspace/labs/lab2/lab2/system_wrapper/platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {system_wrapper}\
-hw {/home/hung/Documents/workingspace/labs/lab2/lab2/system_wrapper.xsa}\
-out {/home/hung/Documents/workingspace/labs/lab2/lab2}

platform write
domain create -name {standalone_ps7_cortexa9_0} -display-name {standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {memory_tests}
platform generate -domains 
platform active {system_wrapper}
domain active {zynq_fsbl}
domain active {standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
