# Experiment 1: Pseudocode

```text
BEGIN VirtualWorkstationSetup

    // Phase 1: Hypervisor Installation
    INSTALL_HYPERVISOR("Oracle VM VirtualBox")
    VERIFY_SERVICE_STATUS("VBoxSVC")

    // Phase 2: Virtual Machine Initialization
    DEFINE VM_Config:
        Name        <- "Windows_98_VM"
        OSType      <- "Windows98"
        RAM_Size    <- 512 MB
        CPU_Cores   <- 1
        Disk_Type   <- VDI (VirtualBox Disk Image)
        Disk_Size   <- 2048 MB
        ISO_Path    <- "C:/ISO/Windows98SE.iso"
    END DEFINE

    CREATE_VIRTUAL_MACHINE(VM_Config.Name, VM_Config.OSType)
    SET_VM_MEMORY(VM_Config.Name, VM_Config.RAM_Size)
    SET_VM_CPUS(VM_Config.Name, VM_Config.CPU_Cores)
    
    // Phase 3: Storage Controller & Disk Attachment
    CREATE_VIRTUAL_DISK(Format=VM_Config.Disk_Type, Size=VM_Config.Disk_Size)
    ATTACH_STORAGE(VM_Config.Name, Controller="IDE", Device="HardDisk", File="Windows_98_VM.vdi")
    ATTACH_STORAGE(VM_Config.Name, Controller="IDE", Device="Optical", File=VM_Config.ISO_Path)

    // Phase 4: Execution and OS Bootstrap
    POWER_ON_VM(VM_Config.Name)
    WHILE (Guest_OS_Installing == TRUE) DO
        EXECUTE_SETUP_ROUTINE()
    END WHILE

    ASSERT_EQUALS(Guest_OS_Status, "DESKTOP_LOADED_SUCCESS")
    PRINT "Virtual Workstation and Guest OS installation completed successfully."

END VirtualWorkstationSetup
```
