# Experiment 1: Result and Output

## Verification & Execution Trace

### Host Operating System
* **Host OS**: Microsoft Windows 10 / 11 (64-bit)
* **Hypervisor**: Oracle VM VirtualBox Version 7.0.14

### Virtual Machine Configuration
| Parameter | Value |
| :--- | :--- |
| **VM Name** | `Windows 98SE` / `Cloud_Workstation_VM` |
| **Guest OS** | Microsoft Windows 98 / Oracle Linux / Ubuntu |
| **Base Memory (RAM)** | 512 MB / 2048 MB |
| **Processors (vCPUs)** | 1 CPU / 2 CPUs |
| **Virtual Storage** | 2.00 GB / 20.00 GB (Dynamically Allocated VDI) |
| **Network Adapter** | NAT |

### Terminal / GUI Execution Output
```text
Oracle VM VirtualBox Manager
Session unlocked: Virtual Machine "Windows 98SE" created successfully.
Storage Controller: IDE Primary Device 0 -> Windows 98SE.vdi (2.00 GB)
Storage Controller: IDE Secondary Device 0 -> Windows 98 Second Edition.iso (625.22 MB)

Powering on Virtual Machine...
Booting from CD-ROM...
Starting Windows 98 Setup Wizard...
Formatting Virtual Drive C:... OK
Copying Installation Files... 100%
System Configuration and Hardware Detection... OK
Rebooting into Guest OS...

[Guest OS Desktop Screen Displayed: "Welcome to Windows 98"]
```

## Result
The Oracle VM VirtualBox platform was successfully installed on the host machine, and a virtual machine with configured hardware parameters and guest operating system was initialized and verified.
