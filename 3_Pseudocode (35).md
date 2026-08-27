# Experiment 9: Pseudocode

```text
BEGIN DockerHubContainerManagement

    // Step 1: Pull and Run Interactive Container
    FUNCTION LaunchInteractiveContainer(ImageName, Command)
        CONTAINER_ID <- DOCKER_RUN(Image=ImageName, Interactive=TRUE, TTY=TRUE, Cmd=Command)
        RETURN CONTAINER_ID
    END FUNCTION

    // Step 2: Namespace Execution
    FUNCTION ExecIntoContainer(ContainerID)
        DOCKER_EXEC(ContainerID, Interactive=TRUE, TTY=TRUE, Cmd="/bin/bash")
        PRINT_ACTIVE_PROCESSES()
    END FUNCTION

    // Step 3: Run Service with Port Forwarding
    FUNCTION LaunchServiceContainer(ImageName, ContainerName, HostPort, ContainerPort)
        DOCKER_RUN(
            Image=ImageName, 
            Name=ContainerName, 
            Detached=TRUE, 
            PortMapping=HostPort + ":" + ContainerPort
        )
        HTTP_RESPONSE <- HTTP_GET("http://localhost:" + HostPort)
        ASSERT_CONTAINS(HTTP_RESPONSE, "Welcome to nginx!")
    END FUNCTION

    // Step 4: Cleanup Workflow
    FUNCTION SystemCleanup()
        FOR EACH c IN DOCKER_GET_RUNNING_CONTAINERS() DO
            DOCKER_STOP(c.id)
        END FOR
        DOCKER_SYSTEM_PRUNE(RemoveVolumes=TRUE, RemoveDangling=TRUE)
    END FUNCTION

    // Execution Order
    LaunchInteractiveContainer("ubuntu:latest", "top")
    LaunchServiceContainer("nginx:latest", "nginx", 8080, 80)
    LaunchServiceContainer("mongo:4.4", "mongo", 8081, 27017)
    SystemCleanup()

END DockerHubContainerManagement
```
