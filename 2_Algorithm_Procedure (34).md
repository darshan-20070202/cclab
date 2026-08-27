# Experiment 9: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Verify Docker CLI**: Execute `docker --version` and `docker info`.
3. **Run Interactive Ubuntu Container**:
   - Run: `docker container run -it --name ubuntu-test ubuntu top`
   - Allocates pseudo-TTY and runs `top` process monitoring.
4. **Inspect Container via Exec**:
   - Open a new terminal.
   - List active containers: `docker container ls`
   - Enter container shell: `docker container exec -it <container_id> bash`
   - Run `ps -ef` inside container to verify namespace process isolation.
   - Exit interactive shell.
5. **Run Detached Nginx Web Server**:
   - Run: `docker container run --detach --publish 8080:80 --name nginx-server nginx`
   - Verify HTTP service: `curl http://localhost:8080`
6. **Run Detached MongoDB Database Server**:
   - Run: `docker container run --detach --publish 8081:27017 --name mongo-server mongo:4.4`
   - Verify native port message: `curl http://localhost:8081`
7. **Inspect Running Containers**:
   - Run `docker container ls` to verify port bindings and container states.
8. **Stop and Clean System**:
   - Stop containers: `docker container stop ubuntu-test nginx-server mongo-server`
   - Remove stopped containers and dangling images: `docker system prune -f`
9. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Run Ubuntu Container**:
   ```bash
   docker container run -it --name ubuntu-top ubuntu top
   ```
2. **Inspect from Another Terminal**:
   ```bash
   docker container ls
   docker container exec -it ubuntu-top bash
   ps -ef
   exit
   ```
3. **Run Nginx Web Server**:
   ```bash
   docker container run --detach --publish 8080:80 --name nginx nginx
   curl http://localhost:8080
   ```
4. **Run MongoDB Container**:
   ```bash
   docker container run --detach --publish 8081:27017 --name mongo mongo:4.4
   curl http://localhost:8081
   ```
5. **Stop and Cleanup**:
   ```bash
   docker container stop nginx mongo ubuntu-top
   docker system prune -f
   ```
