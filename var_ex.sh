#!/bin/bash
#
#assigning system info to variables

HOSTNAME=$(hostname)
KERNAL_VERSION=$(uname  -r)
UPTIME=$(uptime | awk -F',' '{print S1}')
CURRENT_USER=$(whoami)
CURRENT_DIR=$(pwd)


echo "System Information:"
echo "-------------------"
echo "Hostname: $HOSTNAME"
echo "Kernel Version: $KERNEL_VERSION"
echo "Uptime: $UPTIME"
echo "Current User: $CURRENT_USER"
echo "Current Directory: $CURRENT_DIR"

# print scripts pid
 echo "script pid: $$"


