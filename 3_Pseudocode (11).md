# Experiment 4: Pseudocode

```text
BEGIN GAELauncherWorkflow

    // Step 1: SDK & Project Binding
    SDK_INSTANCE <- INITIALIZE_GCLOUD_SDK()
    PROJECT_ID   <- SDK_INSTANCE.SetProject("cloud-lab-project-2026")

    // Step 2: Define Static Routing Rules
    HANDLER_LIST <- NEW List()
    HANDLER_LIST.ADD(Route="/", Target="www/index.html")
    HANDLER_LIST.ADD(Route="/(.*)", Target="www/$1")

    APP_YAML <- COMPOSE_YAML_CONFIG(
        Runtime="python27",
        ApiVersion="1",
        Threadsafe=TRUE,
        Handlers=HANDLER_LIST
    )

    // Step 3: Deployment Execution
    FUNCTION ExecuteDeployment(AppDirectory, ProjectID)
        VALIDATE_CONFIG_FILE(AppDirectory + "/app.yaml")
        PACKAGE_PAYLOAD(AppDirectory)
        
        UPLOAD_STATUS <- GCLOUD_DEPLOY(
            SourceDir=AppDirectory,
            TargetProject=ProjectID,
            PromoteVersion=TRUE
        )
        
        IF (UPLOAD_STATUS == SUCCESS) THEN
            TARGET_URL <- "https://" + ProjectID + ".appspot.com"
            LAUNCH_DEFAULT_BROWSER(TARGET_URL)
            PRINT "Application active at: " + TARGET_URL
        ELSE
            PRINT "Deployment failed with error."
        END IF
    END FUNCTION

    CALL ExecuteDeployment(".", PROJECT_ID)

END GAELauncherWorkflow
```
