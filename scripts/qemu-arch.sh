#/usr/bin/env bash

ARCH_VM_DIR="$HOME/workspace/VM"

qemu-system-x86_64 \
      -enable-kvm \
      -m 8G \
      -smp 8 \
      -cpu host \
      -drive file=$ARCH_VM_DIR/disk.qcow2,format=qcow2 \
      -nic user,hostfwd=tcp::2222-:22 \
      -display none &
state=$?

if [[ state -eq 0 ]];then 
    printf "virtual machine started succecfully"
else
    printf "could not start the virtual machine"
fi
