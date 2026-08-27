#!/bin/bash
# ==============================================================================
# Experiment 6: VM-to-VM and Host-to-Guest File Transfer Automation Script
# Course: CS4V51 Cloud Computing Laboratory
# ==============================================================================

echo "=== Virtual Machine File Transfer Tool ==="

SHARE_NAME="shared_data"
MOUNT_POINT="/mnt/shared_folder"
TARGET_VM_IP="192.168.56.102"
TARGET_USER="student"

# 1. Mount VirtualBox Shared Folder
echo "[*] Step 1: Checking and mounting VirtualBox Shared Folder..."
if [ -d "/media/sf_${SHARE_NAME}" ]; then
    echo "[+] Auto-mounted folder detected at /media/sf_${SHARE_NAME}"
else
    sudo mkdir -p "${MOUNT_POINT}"
    sudo mount -t vboxsf "${SHARE_NAME}" "${MOUNT_POINT}" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "[+] Successfully mounted ${SHARE_NAME} to ${MOUNT_POINT}"
    else
        echo "[-] Shared folder mount skipped or not configured."
    fi
fi

# 2. Generate Sample File for Transfer
SAMPLE_FILE="cloud_lab_transfer_test.txt"
echo "Cloud Computing File Transfer Verification - $(date)" > "${SAMPLE_FILE}"
echo "[+] Created test file: ${SAMPLE_FILE}"

# 3. Transfer File to Remote VM using SCP
echo "[*] Step 2: Initiating Network File Transfer to ${TARGET_VM_IP}..."
ping -c 1 -W 2 "${TARGET_VM_IP}" > /dev/null 2>&1
if [ $? -eq 0 ]; then
    scp -o StrictHostKeyChecking=no "${SAMPLE_FILE}" "${TARGET_USER}@${TARGET_VM_IP}:/tmp/"
    echo "[+] File successfully transferred to ${TARGET_VM_IP}:/tmp/${SAMPLE_FILE}"
else
    echo "[-] Warning: Target VM (${TARGET_VM_IP}) is unreachable. Verify Host-Only Adapter settings."
fi

echo "=== File Transfer Procedure Completed ==="
