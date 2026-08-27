# Experiment 3: Pseudocode

```text
BEGIN GoogleAppEngineServletLifecycle

    // Class Definition
    CLASS HelloWorldServlet EXTENDS HttpServlet
        METHOD doGet(request: HttpServletRequest, response: HttpServletResponse)
            SET response.ContentType <- "text/plain"
            writer <- response.getWriter()
            writer.PRINTLN("Hello, world")
            writer.FLUSH()
        END METHOD
    END CLASS

    // Server Configuration Workflow
    INITIALIZE_DEV_SERVER(Port=8888)
    REGISTER_SERVLET(Path="/helloworld", TargetClass="HelloWorldServlet")
    
    // Request Dispatching Simulation
    ON_HTTP_GET_REQUEST(Path) DO
        IF (Path == "/helloworld") THEN
            CALL HelloWorldServlet.doGet(req, resp)
            RETURN HTTP_200_OK WITH BODY "Hello, world"
        ELSE IF (Path == "/") THEN
            SERVE_STATIC_FILE("index.html")
        ELSE
            RETURN HTTP_404_NOT_FOUND
        END IF
    END ON_HTTP_GET_REQUEST

    // Cloud Deployment Trigger
    FUNCTION DeployToGAE(AppID: String, Version: Integer)
        AUTHENTICATE_GOOGLE_CREDENTIALS()
        UPLOAD_WAR_BUNDLE(Target="https://appengine.google.com/", AppID=AppID, Version=Version)
        RETURN "Application live at http://" + AppID + ".appspot.com/"
    END FUNCTION

END GoogleAppEngineServletLifecycle
```
