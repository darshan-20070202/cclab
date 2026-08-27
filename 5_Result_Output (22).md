# Experiment 6: Result and Output

## Method 1: VirtualBox Shared Folder Mounting Trace
```text
student@ubuntu-vm:~$ sudo mkdir -p /mnt/shared_folder
student@ubuntu-vm:~$ sudo mount -t vboxsf shared_data /mnt/shared_folder
student@ubuntu-vm:~$ ls -l /mnt/shared_folder
total 1024
-rwxrwxrwx 1 root vboxsf 4096 Aug 27 09:15 assignment_notes.pdf
-rwxrwxrwx 1 root vboxsf 2048 Aug 27 09:20 dataset_cloud.csv
student@ubuntu-vm:~$ cat /mnt/shared_folder/dataset_cloud.csv
vm_id,mips,ram,bw
1,250,512,1000
2,500,1024,2000
```

## Method 2: VM-to-VM Secure Copy (SCP)
```text
student@vm1:~$ scp cloud_lab_transfer_test.txt student@192.168.56.102:/tmp/
student@192.168.56.102's password: 
cloud_lab_transfer_test.txt        100%   68    78.2KB/s   00:00    

student@vm2:~$ ls -l /tmp/cloud_lab_transfer_test.txt
-rw-r--r-- 1 student student 68 Aug 27 09:35 /tmp/cloud_lab_transfer_test.txt
student@vm2:~$ cat /tmp/cloud_lab_transfer_test.txt
Cloud Computing File Transfer Verification - Wed Aug 27 09:35:00 IST 2026
```

## Result
The file transfer methods including Shared Folders, USB passthrough, and network-based SCP between host and virtual machines were configured and verified successfully.
