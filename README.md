# CS4V51 Cloud Computing Laboratory Experiments

This repository contains the complete set of practical laboratory exercises for the **CS4V51 Cloud Computing** course.

Each experiment is structured into modular, standardized files:
1. `1_Aim.md` — Objective and scope of the experiment.
2. `2_Algorithm_Procedure.md` — Detailed algorithmic procedure and step-by-step hands-on guide.
3. `3_Pseudocode.md` — Formal structured pseudocode.
4. `4_Program_Code.*` — Executable source code, scripts, and configuration files.
5. `5_Result_Output.md` — Sample execution traces, terminal logs, and verification output.

---

## Index of Experiments

| Ex. No | Experiment Title | Key Tools & Technologies |
| :---: | :--- | :--- |
| **01** | [Virtual Workstation Setup](Experiment_01_Virtual_Workstation_Setup/) | Oracle VM VirtualBox, Type-2 Hypervisor |
| **02** | [VM C Compiler Execution](Experiment_02_VM_C_Compiler_Execution/) | Tiny Core Linux (CorePlus), GCC, compiletc |
| **03** | [Google App Engine Java Servlet](Experiment_03_Google_App_Engine_Java_Servlet/) | Google App Engine SDK, Eclipse, Java Servlets |
| **04** | [GAE Launcher Web Application](Experiment_04_GAE_Launcher_Web_Application/) | Google Cloud SDK (`gcloud`), `app.yaml`, Python |
| **05** | [CloudSim Simulation & Scheduling](Experiment_05_CloudSim_Simulation_Scheduling/) | CloudSim 3.0.3, Apache Commons Math, SJF/FCFS |
| **06** | [VM File Transfer Procedures](Experiment_06_VM_File_Transfer_Procedures/) | Shared Folders, USB Passthrough, SSH/SCP |
| **07** | [Hadoop Single-Node Cluster & WordCount](Experiment_07_Hadoop_Single_Node_WordCount/) | Apache Hadoop 2.7.0, HDFS, YARN, MapReduce Java |
| **08** | [Docker First Container](Experiment_08_Docker_First_Container/) | Docker Engine, Dockerfile, Python Container |
| **09** | [Docker Hub Containers Management](Experiment_09_Docker_Hub_Containers/) | Docker Hub, Ubuntu, Nginx, MongoDB |

---

## Instructions to Push to GitHub

```bash
# 1. Initialize and add all files
git init
git add .
git commit -m "Add complete CS4V51 Cloud Computing laboratory experiments"

# 2. Add remote origin and push
git remote add origin https://github.com/biruthiviraj6-cell/Compiler-Design-Experiments.git
git branch -M main
git push -u origin main
```
