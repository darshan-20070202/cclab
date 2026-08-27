# Experiment 5: Pseudocode

```text
BEGIN CloudSimSimulationEngine

    // Step 1: Initialize CloudSim Core
    num_users  <- 1
    trace_flag <- false
    CloudSim.init(num_users, Calendar.getInstance(), trace_flag)

    // Step 2: Create Infrastructure Components
    datacenter <- CreateDatacenter("Datacenter_0", HostCount=1, HostMIPS=1000, HostRAM=2048)
    broker     <- CreateBroker("DatacenterBroker_0")

    // Step 3: Create Virtual Machines
    vmList <- NEW List()
    FOR i FROM 0 TO 1 DO
        vm <- NEW Vm(
            id = i, 
            userId = broker.getId(), 
            mips = 250 * (i + 1), 
            pesNumber = 1, 
            ram = 512, 
            bw = 1000, 
            size = 10000, 
            vmm = "Xen", 
            scheduler = NEW CloudletSchedulerTimeShared()
        )
        vmList.ADD(vm)
    END FOR
    broker.submitVmList(vmList)

    // Step 4: Create Cloudlets (Tasks)
    cloudletList <- NEW List()
    taskLengths  <- [40000, 10000, 20000, 50000] // Million Instructions
    FOR j FROM 0 TO LENGTH(taskLengths) - 1 DO
        cloudlet <- NEW Cloudlet(
            id = j, 
            length = taskLengths[j], 
            pesNumber = 1, 
            fileSize = 300, 
            outputSize = 300, 
            utilizationModel = NEW UtilizationModelFull()
        )
        cloudlet.setUserId(broker.getId())
        cloudletList.ADD(cloudlet)
    END FOR

    // Step 5: Apply Shortest Job First (SJF) Scheduling Sort
    SORT_ASCENDING(cloudletList, KEY = cloudlet.length)
    broker.submitCloudletList(cloudletList)

    // Step 6: Run & Evaluate
    CloudSim.startSimulation()
    results <- broker.getCloudletReceivedList()
    CloudSim.stopSimulation()

    PRINT_SIMULATION_SUMMARY_TABLE(results)

END CloudSimSimulationEngine
```
