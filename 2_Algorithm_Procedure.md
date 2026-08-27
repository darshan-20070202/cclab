# Experiment 1: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Download Hypervisor**: Access the official Oracle VM VirtualBox portal and download the platform package for Windows hosts.
3. **Execute Installer**: Run the setup executable with administrative privileges.
4. **Select Components**: Configure core components (VirtualBox Application, USB Support, Networking, Python bindings) and target install path.
5. **Acknowledge Network Reset**: Accept the temporary network interface reset warning.
6. **Complete Setup**: Finalize installation and launch Oracle VM VirtualBox Manager.
7. **Create New Virtual Machine**:
   - Provide a unique VM identifier/name.
   - Specify VM storage directory.
   - Select Guest OS Type (Microsoft Windows / Linux) and Version.
   - Attach the Guest OS ISO installation image.
8. **Allocate Hardware Resources**:
   - Set Base Memory (RAM) (e.g., 512 MB – 2048 MB).
   - Set Virtual Processors (1–2 vCPUs).
   - Enable/Disable EFI according to OS specifications.
9. **Configure Virtual Storage**:
   - Create a Virtual Hard Disk (VDI format).
   - Choose dynamically allocated storage (e.g., 2.00 GB – 20.00 GB).
10. **Boot & Install Guest OS**:
    - Start VM instance.
    - Follow OS installation wizard (partitioning, file copy, user setup).
11. **Verify Desktop Environment**: Confirm successful boot into the guest operating system.
12. **Stop**

---

## Step-by-Step Hands-On Procedure

### Part A: Installing Oracle VM VirtualBox
1. Open a web browser and navigate to `https://www.virtualbox.org/wiki/Downloads`.
2. Under **VirtualBox platform packages**, click on **Windows hosts** to download the installer (`VirtualBox-7.x.x-Win.exe`).
3. Run the downloaded installer. Click **Next** on the Welcome screen.
4. Keep the default custom setup configuration and install location (`C:\Program Files\Oracle\VirtualBox\`). Click **Next**.
5. When prompted with the **Warning: Network Interfaces** dialog, click **Yes** to proceed with interface driver installation.
6. Click **Install**. After completion, check **Start Oracle VM VirtualBox after installation** and click **Finish**.

### Part B: Creating and Configuring the Virtual Machine
1. In Oracle VM VirtualBox Manager, click the **New** icon (or press `Ctrl + N`).
2. Enter the VM configuration:
   - **Name**: `Windows 98SE` / `Ubuntu-VM`
   - **Folder**: Default VM storage folder (`C:\Users\<User>\VirtualBox VMs`)
   - **ISO Image**: Browse and select the guest operating system ISO image.
   - **Type**: Select OS Type (`Microsoft Windows` / `Linux`).
   - **Version**: Select target version (`Windows 98` / `Ubuntu (64-bit)`).
3. Click **Next** to configure Hardware:
   - **Base Memory**: Allocate `512 MB` (for legacy OS) or `2048 MB+` (for modern Linux).
   - **Processors**: Assign `1 CPU` or `2 CPUs`.
4. Click **Next** to configure Virtual Hard Disk:
   - Select **Create a Virtual Hard Disk Now**.
   - Specify disk capacity (e.g., `2.00 GB` for Windows 98 or `20.00 GB` for modern Linux).
5. Review the VM Summary and click **Finish**.

### Part C: Starting the VM and Installing Guest OS
1. Select the created VM from the left panel and click the green **Start** arrow.
2. The virtual machine will power on and boot from the attached ISO installation medium.
3. Complete the on-screen setup prompts (file formatting, system setup, user creation).
4. Upon reboot, verify that the Guest OS desktop loads successfully.
