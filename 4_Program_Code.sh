#!/bin/bash
# ==============================================================================
# Experiment 1: Virtual Workstation Automated Provisioning using VBoxManage CLI
# Course: CS4V51 Cloud Computing Laboratory
# ==============================================================================

VM_NAME="Cloud_Workstation_VM"
OSTYPE="Ubuntu_64"
RAM_MB=2048
CPU_COUNT=2
VDI_SIZE_MB=20480
VDI_PATH="${HOME}/VirtualBox VMs/${VM_NAME}/${VM_NAME}.vdi"

echo "======================================================"
echo " Starting Automated VirtualBox VM Creation: ${VM_NAME}"
echo "======================================================"

# Step 1: Create VM and Register
VBoxManage createvm --name "${VM_NAME}" --ostype "${OSTYPE}" --register
echo "[+] VM created and registered."

# Step 2: Configure System Hardware (RAM, CPU, Boot Order, Video Memory)
VBoxManage modifyvm "${VM_NAME}"     --memory ${RAM_MB}     --cpus ${CPU_COUNT}     --vram 128     --boot1 dvd     --boot2 disk     --boot3 none     --boot4 none     --nic1 nat     --graphicscontroller vmsvga
echo "[+] Hardware parameters configured: ${RAM_MB}MB RAM, ${CPU_COUNT} CPUs."

# Step 3: Create Storage Controllers (SATA and IDE)
VBoxManage storagectl "${VM_NAME}" --name "SATA Controller" --add sata --controller IntelAhci --bootable on
VBoxManage storagectl "${VM_NAME}" --name "IDE Controller" --add ide
echo "[+] Storage controllers initialized."

# Step 4: Create Virtual Hard Disk
mkdir -p "${HOME}/VirtualBox VMs/${VM_NAME}"
VBoxManage createmedium disk --filename "${VDI_PATH}" --size ${VDI_SIZE_MB} --format VDI
echo "[+] Virtual Hard Disk created at ${VDI_PATH} (${VDI_SIZE_MB} MB)."

# Step 5: Attach Hard Disk to SATA Controller
VBoxManage storageattach "${VM_NAME}"     --storagectl "SATA Controller"     --port 0     --device 0     --type hdd     --medium "${VDI_PATH}"
echo "[+] Hard disk attached."

# Step 6: Print Configuration Summary
echo "======================================================"
echo " VM Setup Completed Successfully!"
echo " Use: VBoxManage startvm "${VM_NAME}" --type gui"
echo "======================================================"
VBoxManage showvminfo "${VM_NAME}" --machinereadable | grep -E "name|memory|cpus|ostype"
