# Experiment 3: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Install GAE SDK**: Download and integrate the Google App Engine Java SDK with Eclipse IDE.
3. **Create Project**:
   - In Eclipse, click **Google Icon** -> **New Web Application Project**.
   - Set Project Name: `HelloWorld`.
   - Set Package: `com.mkyong` / `com.example.appengine`.
   - Uncheck GWT (Google Web Toolkit); enable Google App Engine SDK.
4. **Define Directory Structure**:
   - `src/`: Java source files (`HelloWorldServlet.java`).
   - `war/`: Public web assets (`index.html`, `favicon.ico`).
   - `war/WEB-INF/`: Configuration files (`appengine-web.xml`, `web.xml`, `logging.properties`, `lib/`).
5. **Implement Servlet**:
   - Create `HelloWorldServlet.java` extending `HttpServlet`.
   - Implement `doGet(HttpServletRequest req, HttpServletResponse resp)` writing `"Hello, world"` to response stream.
6. **Configure XML Descriptors**:
   - In `web.xml`: Map servlet name to class and URL pattern `/helloworld`.
   - In `appengine-web.xml`: Specify application ID and version.
7. **Local Execution**:
   - Run project as **Web Application**.
   - Verify DevAppServer initialization at `http://localhost:8888/`.
   - Test servlet endpoint at `http://localhost:8888/helloworld`.
8. **Cloud Deployment**:
   - Click **Deploy to App Engine**.
   - Authenticate with Google Account and deploy.
   - Verify cloud deployment at `http://<app-id>.appspot.com/`.
9. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Eclipse Project Creation**:
   - Open Eclipse -> **File** -> **New** -> **Web Application Project**.
   - Project name: `HelloWorld`, Package: `com.mkyong`.
   - Select **Use Google App Engine** (Version: `appengine-java-sdk-1.x.x`).
2. **Servlet Implementation (`HelloWorldServlet.java`)**:
   ```java
   package com.mkyong;
   import java.io.IOException;
   import javax.servlet.http.*;

   public class HelloWorldServlet extends HttpServlet {
       public void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
           resp.setContentType("text/plain");
           resp.getWriter().println("Hello, world");
       }
   }
   ```
3. **Configure `appengine-web.xml`**:
   ```xml
   <?xml version="1.0" encoding="utf-8"?>
   <appengine-web-app xmlns="http://appengine.google.com/ns/1.0">
       <application>mkyong123</application>
       <version>1</version>
       <threadsafe>true</threadsafe>
       <system-properties>
           <property name="java.util.logging.config.file" value="WEB-INF/logging.properties"/>
       </system-properties>
   </appengine-web-app>
   ```
4. **Configure `web.xml`**:
   ```xml
   <?xml version="1.0" encoding="utf-8"?>
   <web-app xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
            xmlns="http://java.sun.com/xml/ns/javaee"
            version="2.5">
       <servlet>
           <servlet-name>HelloWorld</servlet-name>
           <servlet-class>com.mkyong.HelloWorldServlet</servlet-class>
       </servlet>
       <servlet-mapping>
           <servlet-name>HelloWorld</servlet-name>
           <url-pattern>/helloworld</url-pattern>
       </servlet-mapping>
       <welcome-file-list>
           <welcome-file>index.html</welcome-file>
       </welcome-file-list>
   </web-app>
   ```
5. **Run Locally**: Right-click project -> **Run As** -> **Web Application**. Open browser to `http://localhost:8888/helloworld`.
6. **Deploy**: Click **Deploy to App Engine** icon on the toolbar, authenticate, and view at `http://mkyong123.appspot.com/`.
