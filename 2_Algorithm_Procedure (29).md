# Experiment 8: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Install Docker Engine**:
   - Update repository indices: `sudo apt update`
   - Install Docker package: `sudo apt install docker.io`
   - Verify engine: `sudo docker run hello-world`
3. **Create Project Directory**:
   - Create workspace folder: `mkdir docker-hello && cd docker-hello`
4. **Create Python Application (`main.py`)**:
   - Write script printing: `"Docker is magic!"`
5. **Create Dockerfile (`Dockerfile`)**:
   - Base image: `FROM python:latest`
   - Copy source: `COPY main.py /`
   - Define execution entry: `CMD ["python", "./main.py"]`
6. **Build Image**:
   - Execute: `docker build -t python-test .`
7. **Run Container**:
   - Execute: `docker run python-test`
8. **Inspect Lifecycle & Cleanup**:
   - List active/stopped containers: `docker ps -a`
   - Clean containers: `docker rm <container_id>`
9. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Install and Start Docker**:
   ```bash
   sudo apt update
   sudo apt install -y docker.io
   sudo systemctl start docker
   sudo systemctl enable docker
   ```
2. **Create Project Files**:
   ```bash
   mkdir -p ~/docker-first-app && cd ~/docker-first-app
   ```
   Create `main.py`:
   ```python
   #!/usr/bin/env python3
   print("Docker is magic!")
   ```
   Create `Dockerfile`:
   ```dockerfile
   FROM python:latest
   COPY main.py /
   CMD [ "python", "./main.py" ]
   ```
3. **Build the Docker Image**:
   ```bash
   sudo docker build -t python-test .
   ```
4. **Run the Container**:
   ```bash
   sudo docker run python-test
   ```
5. **Manage Containers**:
   ```bash
   sudo docker image ls
   sudo docker ps -a
   sudo docker rm $(sudo docker ps -a -q)
   ```
