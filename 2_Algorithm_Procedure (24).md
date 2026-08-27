# Experiment 7: Algorithm and Procedure

## Algorithm

### Part A: Hadoop Cluster Setup
1. **Start**
2. **Install Prerequisites**: Install OpenJDK 7/8 and OpenSSH Server (`sudo apt install openjdk-8-jdk openssh-server`).
3. **Configure Passwordless SSH**:
   - Generate RSA keypair: `ssh-keygen -t rsa -P "" -f ~/.ssh/id_rsa`.
   - Authorize key: `cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys`.
   - Verify login: `ssh localhost`.
4. **Create Hadoop Group and User**: `sudo addgroup hadoop` and `sudo adduser --ingroup hadoop hadoop`.
5. **Install Hadoop**: Extract `hadoop-2.7.0.tar.gz` to `/usr/local/lib/hadoop-2.7.0`.
6. **Set Environment Variables**: Update `~/.bashrc` with `JAVA_HOME`, `HADOOP_INSTALL`, `PATH`.
7. **Configure Hadoop XML Files**:
   - `hadoop-env.sh`: Export `JAVA_HOME`.
   - `core-site.xml`: Set `fs.default.name` -> `hdfs://localhost:9000`.
   - `hdfs-site.xml`: Set `dfs.replication` -> `1`, namenode/datanode storage paths.
   - `mapred-site.xml`: Set `mapreduce.framework.name` -> `yarn`.
   - `yarn-site.xml`: Configure `yarn.nodemanager.aux-services` -> `mapreduce_shuffle`.
8. **Format NameNode**: `hdfs namenode -format`.
9. **Start Daemons**: `start-dfs.sh` and `start-yarn.sh`.
10. **Verify Processes**: Run `jps` to confirm all 5 daemons are active.

### Part B: MapReduce WordCount Program
1. **Map Step**: Tokenize input text lines and emit key-value pairs `<word, 1>`.
2. **Shuffle & Sort Step**: Group identical keys across mapper outputs.
3. **Reduce Step**: Sum the integer values for each key and emit `<word, total_count>`.
4. **Compile & Run**:
   - Compile `WordCount.java` and package into `wc.jar`.
   - Upload text input to HDFS: `hdfs dfs -put input.txt /wordcount/input`.
   - Execute job: `hadoop jar wc.jar WordCount /wordcount/input /wordcount/output`.
   - Read output: `hdfs dfs -cat /wordcount/output/part-r-00000`.
5. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Configure Environment in `~/.bashrc`**:
   ```bash
   export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
   export HADOOP_INSTALL=/usr/local/lib/hadoop-2.7.0
   export PATH=$PATH:$HADOOP_INSTALL/bin:$HADOOP_INSTALL/sbin
   export HADOOP_MAPRED_HOME=$HADOOP_INSTALL
   export HADOOP_COMMON_HOME=$HADOOP_INSTALL
   export HADOOP_HDFS_HOME=$HADOOP_INSTALL
   export YARN_HOME=$HADOOP_INSTALL
   ```
2. **Format and Start Hadoop Services**:
   ```bash
   hdfs namenode -format
   start-dfs.sh
   start-yarn.sh
   jps
   ```
3. **Compile WordCount Java Program**:
   ```bash
   hadoop com.sun.tools.javac.Main WordCount.java
   jar cf wc.jar WordCount*.class
   ```
4. **Create HDFS Directories and Upload Input**:
   ```bash
   hdfs dfs -mkdir -p /user/joe/wordcount/input
   echo "Hello World Goodbye World Hadoop Hello World" > input.txt
   hdfs dfs -put input.txt /user/joe/wordcount/input/
   ```
5. **Run MapReduce Job & Check Result**:
   ```bash
   hadoop jar wc.jar WordCount /user/joe/wordcount/input /user/joe/wordcount/output
   hdfs dfs -cat /user/joe/wordcount/output/part-r-00000
   ```
