# Experiment 8: Result and Output

## Docker Image Build Log (`docker build -t python-test .`)
```text
$ sudo docker build -t python-test .
Sending build context to Docker daemon  3.072kB
Step 1/3 : FROM python:latest
latest: Pulling from library/python
0a2b43a72660: Pull complete 
18bdd1e546d2: Pull complete 
8198342c3e05: Pull complete 
Digest: sha256:4a5c687e35b7199468962c64b6351239c81729b8c0e2a39f1f1092e071987d6e
Status: Downloaded newer image for python:latest
 ---> 7a83d73b22b1
Step 2/3 : COPY main.py /
 ---> 4f828a2a912e
Step 3/3 : CMD [ "python", "./main.py" ]
 ---> Running in c92e105db37a
Removing intermediate container c92e105db37a
 ---> e1682f45bb02
Successfully built e1682f45bb02
Successfully tagged python-test:latest
```

## Container Execution Output (`docker run python-test`)
```text
$ sudo docker run python-test
========================================
         Docker is magic!               
========================================
Python Version : 3.12.2
OS Platform    : Linux 6.6.137+
Application executed successfully inside container.
```

## Result
The Docker container environment was installed, and a custom containerized Python application was built and executed successfully.
