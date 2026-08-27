# Experiment 8: Pseudocode

```text
BEGIN DockerContainerizationWorkflow

    // Step 1: Host Preparation
    INITIALIZE_CONTAINER_RUNTIME("docker.io")
    VERIFY_SOCKET_CONNECTION("/var/run/docker.sock")

    // Step 2: Image Specification (Dockerfile)
    DEFINE ImageSpec:
        BaseImage     <- "python:latest"
        HostSource    <- "main.py"
        ContainerDest <- "/main.py"
        EntryPoint    <- ["python", "./main.py"]
    END DEFINE

    // Step 3: Build Image
    FUNCTION BuildImage(ContextPath, TagName)
        PULL_BASE_IMAGE(ImageSpec.BaseImage)
        INJECT_FILE(ImageSpec.HostSource, ImageSpec.ContainerDest)
        SET_DEFAULT_COMMAND(ImageSpec.EntryPoint)
        COMMIT_IMAGE(TagName)
        RETURN ImageID
    END FUNCTION

    // Step 4: Container Instantiation
    FUNCTION RunContainer(TagName)
        containerInstance <- ALLOCATE_CONTAINER_NAMESPACE(TagName)
        START_PROCESS(containerInstance, Command=ImageSpec.EntryPoint)
        CAPTURE_STDOUT(containerInstance)
        DESTROY_CONTAINER_IF_STOPPED(containerInstance)
    END FUNCTION

    ImageID <- BuildImage(".", "python-test")
    RunContainer("python-test")

END DockerContainerizationWorkflow
```
