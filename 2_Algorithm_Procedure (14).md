# Experiment 5: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Initialize CloudSim Package**:
   - Set user count, calendar, and trace flags.
   - Call `CloudSim.init(num_user, calendar, trace_flag)`.
3. **Create Datacenter Entity**:
   - Define Host hardware: Host PEs (cores), RAM (e.g. 2048 MB), Storage (1,000,000 MB), Bandwidth (10,000 Mbps).
   - Assign `PeProvisionerSimple`, `RamProvisionerSimple`, `BwProvisionerSimple`, and `VmSchedulerTimeShared`.
   - Instantiate `Datacenter` with `DatacenterCharacteristics`.
4. **Create DatacenterBroker**:
   - Instantiate `DatacenterBroker` to handle VM and Cloudlet mapping.
5. **Create Virtual Machines (VMs)**:
   - Define VM parameters: `vmId`, `mips` (e.g. 250, 500), `pesNumber=1`, `ram=512`, `bw=1000`, `size=10000`, `vmm="Xen"`.
   - Set `CloudletSchedulerTimeShared` or `CloudletSchedulerSpaceShared`.
   - Submit VM list to broker (`broker.submitVmList(vmList)`).
6. **Create Cloudlets (Tasks) & Schedule**:
   - Define Cloudlet parameters: `cloudletId`, `length` (MI), `pesNumber=1`, `fileSize=300`, `outputSize=300`, `UtilizationModelFull`.
   - Sort Cloudlets based on scheduling criteria (e.g., Shortest Job First - ascending length).
   - Bind Cloudlets to target VMs.
   - Submit Cloudlet list to broker (`broker.submitCloudletList(cloudletList)`).
7. **Execute Simulation**:
   - Call `CloudSim.startSimulation()`.
8. **Collect and Display Results**:
   - Retrieve executed list via `broker.getCloudletReceivedList()`.
   - Print summary table: Cloudlet ID, Status, Datacenter ID, VM ID, Time, Start Time, Finish Time.
9. **Stop Simulation**:
   - Call `CloudSim.stopSimulation()`.
10. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Download Required Archives**:
   - `cloudsim-3.0.3.tar.gz` / `.zip` from GitHub.
   - `commons-math3-3.6.1-bin.zip` from Apache Commons.
2. **Configure Eclipse Java Project**:
   - In Eclipse, click **File** -> **New** -> **Java Project**.
   - Project Name: `Cloudsim`.
   - Uncheck **Use default location**, browse to extracted `cloudsim-3.0.3` directory.
   - Click **Next** -> Go to **Libraries** tab.
   - Click **Add External JARs** and select `commons-math3-3.6.1.jar`. Click **Finish**.
3. **Execute Example Simulation**:
   - Expand `examples` -> `org.cloudbus.cloudsim.examples` -> Open `CloudSimExample1.java`.
   - Run the program (`Ctrl + F11`).
4. **Implement Custom Scheduling Simulation**:
   - Create class `CloudSimSchedulingExample.java` implementing SJF cloudlet allocation.
   - Run simulation and verify tabular results in Eclipse console.
