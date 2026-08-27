# Experiment 5: Result and Output

## Simulation Console Output
```text
Starting CloudSim Scheduling Simulation...
Initialising...
Starting CloudSim version 3.0
Datacenter_0 is starting...
Broker is starting...
Entities started.
0.0: Broker: Cloud Resource List received with 1 resource(s)
0.0: Broker: Trying to Create VM #0 in Datacenter_0
0.0: Broker: Trying to Create VM #1 in Datacenter_0
0.1: Broker: VM #0 has been created in Datacenter #2, Host #0
0.1: Broker: VM #1 has been created in Datacenter #2, Host #0
0.1: Broker: Sending cloudlet 1 to VM #0
0.1: Broker: Sending cloudlet 2 to VM #1
0.1: Broker: Sending cloudlet 3 to VM #0
0.1: Broker: Sending cloudlet 0 to VM #1
40.1: Broker: Cloudlet 1 received
80.1: Broker: Cloudlet 2 received
120.1: Broker: Cloudlet 3 received
160.1: Broker: Cloudlet 0 received
160.1: Broker: All Cloudlets executed. Finishing...
160.1: Broker: Destroying VM #0
160.1: Broker: Destroying VM #1
Broker is shutting down...
Simulation: No more future events
Datacenter_0 is shutting down...
Broker is shutting down...
Simulation completed.

========== OUTPUT ==========
Cloudlet ID    STATUS     Data center ID   VM ID   Time    Start Time   Finish Time
    1          SUCCESS          2            0     40.0       0.1          40.1
    2          SUCCESS          2            1     40.0       0.1          40.1
    3          SUCCESS          2            0     80.0      40.1         120.1
    0          SUCCESS          2            1     80.0      40.1         160.1
CloudSim Scheduling Simulation finished!
```

## Result
The cloud simulation environment was configured with CloudSim in Eclipse, and a cloud scenario with Datacenter, Hosts, VMs, and Cloudlet scheduling was simulated successfully.
