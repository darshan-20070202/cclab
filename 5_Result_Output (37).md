# Experiment 9: Result and Output

## 1. Running Ubuntu Container (`top`)
```text
$ docker container run -it ubuntu top
top - 20:32:46 up 3 days, 17:40, 0 users, load average: 0.00, 0.01, 0.00
Tasks: 1 total, 1 running, 0 sleeping, 0 stopped, 0 zombie
%Cpu(s):  0.0 us,  0.1 sy,  0.0 ni, 99.9 id,  0.0 wa,  0.0 hi,  0.0 si
KiB Mem :  2046768 total,   173308 free,   117248 used,  1756212 buff/cache
KiB Swap:  1048572 total,  1048572 free,        0 used.  1548356 avail Mem 

  PID USER      PR  NI    VIRT    RES    SHR S  %CPU %MEM     TIME+ COMMAND
    1 root      20   0   36636   3072   2640 R   0.3  0.2   0:00.04 top
```

## 2. Executing Shell Inside Container (`docker exec`)
```text
$ docker container exec -it ubuntu-top bash
root@b3ad2a23fab3:/# ps -ef
UID        PID  PPID  C STIME TTY          TIME CMD
root         1     0  0 20:34 ?        00:00:00 top
root        17     0  0 21:06 pts/1    00:00:00 bash
root        27    17  0 21:14 pts/1    00:00:00 ps -ef
root@b3ad2a23fab3:/# exit
```

## 3. Running Nginx & MongoDB Containers
```text
$ docker container run --detach --publish 8080:80 --name nginx nginx
d6777df89fea9a8123...

$ curl http://localhost:8080
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
...
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and working.</p>
</body>
</html>

$ docker container run --detach --publish 8081:27017 --name mongo mongo:4.4
ead80a0db505...

$ docker container ls
CONTAINER ID   IMAGE       COMMAND                  STATUS         PORTS                     NAMES
d6777df89fea   nginx       "/docker-entrypoint.…"   Up 3 minutes   0.0.0.0:8080->80/tcp      nginx
ead80a0db505   mongo:4.4   "docker-entrypoint.s…"   Up 3 minutes   0.0.0.0:8081->27017/tcp   mongo
```

## 4. Container Cleanup (`docker system prune`)
```text
$ docker container stop nginx mongo
nginx
mongo
$ docker system prune -f
Deleted Containers:
d6777df89fea7872fd96ea4695795c41150a06067d605f69702dbcb9ce49492c9
ead80a0db50560abd5ee65b1e2732ddc02b971a86e22de1c1c446dab165462a08
Total reclaimed space: 142.6MB
```

## Result
Official images from Docker Hub (Ubuntu, Nginx, MongoDB) were pulled, deployed with port mapping, inspected via namespace execution, and managed successfully.
