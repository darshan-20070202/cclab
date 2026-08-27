# Experiment 3: Result and Output

## Local Development Server Console Output
```text
[INFO] The server is running at http://localhost:8888/
[INFO] The admin console is running at http://localhost:8888/_ah/admin
[INFO] Initializing Google App Engine Java DevAppServer...
[INFO] Deployment unit /war registered successfully.
```

## HTTP Request & Response Verification

### Local Testing:
* **URL**: `http://localhost:8888/`
  ```html
  <h1>Hello App Engine!</h1>
  <p>Available Servlets:</p>
  <a href="/helloworld">HelloWorld</a>
  ```
* **URL**: `http://localhost:8888/helloworld`
  ```text
  Hello, world
  ```

### Cloud Deployment Output:
```text
Deploying application 'mkyong123', version 1 to Google App Engine...
Uploading application files... 100%
Closing update: Checking status of deployed application...
Success! Application deployed to: http://mkyong123.appspot.com/
```

## Result
The Google App Engine SDK and Eclipse development environment were configured, and a Java web servlet application was developed, tested on localhost:8888, and deployed to Google App Engine.
