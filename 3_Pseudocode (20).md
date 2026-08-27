# Experiment 6: Pseudocode

```text
BEGIN FileTransferProtocols

    FUNCTION TransferViaSharedFolder(HostPath: String, GuestMountPoint: String, ShareName: String)
        REGISTER_VBOX_SHARE(HostPath, ShareName, AutoMount=TRUE, Permanent=TRUE)
        IF (Guest_OS == "Linux") THEN
            EXECUTE_IN_GUEST("mkdir -p " + GuestMountPoint)
            EXECUTE_IN_GUEST("mount -t vboxsf " + ShareName + " " + GuestMountPoint)
            VERIFY_GUEST_DIRECTORY(GuestMountPoint)
        ELSE IF (Guest_OS == "Windows") THEN
            NETWORK_PATH <- "\\VBOXSVR\" + ShareName
            MAP_NETWORK_DRIVE(DriveLetter="Z:", RemotePath=NETWORK_PATH)
        END IF
    END FUNCTION

    FUNCTION TransferViaSCP(SourceFile: String, TargetHostIP: String, TargetUser: String, TargetPath: String)
        TEST_PING_CONNECTIVITY(TargetHostIP)
        AUTHENTICATE_SSH(TargetHostIP, TargetUser)
        
        OPEN_SSH_CHANNEL(TargetHostIP, Port=22)
        STREAM_ENCRYPTED_PAYLOAD(SourceFile -> TargetPath)
        CLOSE_SSH_CHANNEL()
        
        ASSERT_FILE_EXISTS(TargetHostIP, TargetPath + "/" + SourceFile)
        PRINT "File transfer over SSH/SCP successful."
    END FUNCTION

    // Workflow Selection
    CALL TransferViaSharedFolder("C:/HostData", "/mnt/host_share", "HostData")
    CALL TransferViaSCP("dataset.tar.gz", "192.168.56.101", "student", "/home/student/")

END FileTransferProtocols
```
