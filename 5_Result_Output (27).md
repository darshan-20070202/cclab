# Experiment 7: Result and Output

## Hadoop Daemons Verification (`jps`)
```text
student@ubuntu:~$ jps
5990 NameNode
6142 DataNode
6334 SecondaryNameNode
6498 ResourceManager
6696 NodeManager
6927 Jps
```

## MapReduce Execution Output
```text
student@ubuntu:~$ hadoop jar wc.jar WordCount /user/joe/wordcount/input /user/joe/wordcount/output
26/08/27 09:40:12 INFO client.RMProxy: Connecting to ResourceManager at localhost/127.0.0.1:8032
26/08/27 09:40:13 INFO input.FileInputFormat: Total input paths to process : 1
26/08/27 09:40:13 INFO mapreduce.JobSubmitter: number of splits:1
26/08/27 09:40:14 INFO mapreduce.Job: Running job: job_1466419200000_0001
26/08/27 09:40:20 INFO mapreduce.Job: Job job_1466419200000_0001 running in uber mode : false
26/08/27 09:40:20 INFO mapreduce.Job:  map 0% reduce 0%
26/08/27 09:40:26 INFO mapreduce.Job:  map 100% reduce 0%
26/08/27 09:40:32 INFO mapreduce.Job:  map 100% reduce 100%
26/08/27 09:40:33 INFO mapreduce.Job: Job job_1466419200000_0001 completed successfully
```

## Output File Content (`hdfs dfs -cat`)
```text
student@ubuntu:~$ hdfs dfs -cat /user/joe/wordcount/output/part-r-00000
Bye        1
Goodbye    1
Hadoop     2
Hello      2
World      3
```

## Result
A single-node Hadoop cluster was configured and initialized, and the MapReduce WordCount application was executed successfully on HDFS data.
