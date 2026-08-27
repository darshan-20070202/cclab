# Experiment 6: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Select File Transfer Technique**:
   - **Method A**: Bidirectional Drag & Drop / Shared Clipboard.
   - **Method B**: Host-Guest Shared Folders.
   - **Method C**: USB Controller Passthrough.
   - **Method D**: Network File Transfer (SCP / SSH).
3. **Execute Method A (Clipboard / Drag & Drop)**:
   - In VM window, click **Devices** -> **Drag and Drop** -> Select **Bidirectional**.
   - Click **Devices** -> **Shared Clipboard** -> Select **Bidirectional**.
   - Drag files directly across host and guest desktop boundaries.
4. **Execute Method B (VirtualBox Shared Folders)**:
   - Install Guest Additions (`Devices` -> `Insert Guest Additions CD image`).
   - Open **Settings** -> **Shared Folders** -> Click **Add Share (+)**.
   - Select Folder Path on host, set Folder Name (e.g. `shared_data`), check **Auto-mount** and **Make Permanent**.
   - In Linux guest, mount or access via `/media/sf_shared_data` (add user to `vboxsf` group).
5. **Execute Method C (USB Controller)**:
   - Install **VirtualBox Extension Pack** via `File` -> `Tools` -> `Extension Pack Manager`.
   - Open VM **Settings** -> **USB** -> Enable `USB 3.0 (xHCI) Controller`.
   - Add USB Device Filter for target flash drive.
6. **Execute Method D (Network Transfer via SCP)**:
   - Configure Host-Only / Bridged adapter on both VMs to place them on the same subnet.
   - Start OpenSSH server on Target VM: `sudo systemctl start ssh`.
   - From Source VM, transfer file: `scp file.txt user@<Target_IP>:/home/user/`.
7. **Verify Integrity**: Confirm file contents match on target destination.
8. **Stop**

---

## Step-by-Step Hands-On Procedure

### Method 1: VirtualBox Shared Folders
1. In the guest Linux terminal, add user to group:
   ```bash
   sudo usermod -aG vboxsf $USER
   ```
2. Manually mount if not auto-mounted:
   ```bash
   sudo mkdir -p /mnt/host_share
   sudo mount -t vboxsf shared_data /mnt/host_share
   ls -la /mnt/host_share
   ```

### Method 2: Secure Network File Copy (SCP between VMs)
1. On Receiver VM (IP: `192.168.56.101`):
   ```bash
   sudo apt install openssh-server
   sudo systemctl enable --now ssh
   ```
2. On Sender VM:
   ```bash
   scp test_dataset.csv user@192.168.56.101:/home/user/transferred_files/
   ```
3. On Receiver VM, verify:
   ```bash
   ls -lh /home/user/transferred_files/
   ```
