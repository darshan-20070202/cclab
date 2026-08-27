# Experiment 4: Algorithm and Procedure

## Algorithm

1. **Start**
2. **Project Setup**: Create or select a Google Cloud Console Project and record the `PROJECT_ID`.
3. **Initialize CLI**:
   - Install Google Cloud SDK.
   - Run `gcloud init` to authenticate user and select project.
4. **Create Directory Hierarchy**:
   ```text
   project-directory/
   ├── app.yaml
   └── www/
       ├── index.html
       └── css/
           └── style.css
   ```
5. **Configure `app.yaml`**:
   - Define runtime environment (e.g., `runtime: python27` / `runtime: python39`).
   - Define URL handlers mapping `/` and static regex `/(.*)` to directory `www/`.
6. **Create Web Content**:
   - Author `www/index.html` with webpage markup.
   - Author `www/css/style.css` with styling rules.
7. **Deploy Application**:
   - Run `gcloud app deploy --project [PROJECT_ID]`.
8. **Launch and Verify**:
   - Run `gcloud app browse` to open browser.
   - Validate live cloud endpoint `https://[PROJECT_ID].appspot.com`.
9. **Stop**

---

## Step-by-Step Hands-On Procedure

1. **Install and Initialize Google Cloud SDK**:
   ```bash
   gcloud init
   ```
2. **Create Project Files**:
   Create a project directory and create `app.yaml`:
   ```yaml
   runtime: python27
   api_version: 1
   threadsafe: true

   handlers:
   - url: /
     static_files: www/index.html
     upload: www/index.html

   - url: /(.*)
     static_files: www/\1
     upload: www/(.*)
   ```
3. **Create `www/index.html`**:
   ```html
   <!DOCTYPE html>
   <html>
   <head>
       <title>Hello, world!</title>
       <link rel="stylesheet" type="text/css" href="/css/style.css">
   </head>
   <body>
       <h1>Hello, world!</h1>
       <p>This is a simple static HTML file served from Google App Engine.</p>
   </body>
   </html>
   ```
4. **Create `www/css/style.css`**:
   ```css
   body {
       font-family: Arial, sans-serif;
       background-color: #f4f4f9;
       margin: 40px;
   }
   h1 {
       color: #1a73e8;
   }
   ```
5. **Deploy Application**:
   ```bash
   gcloud app deploy
   ```
6. **Browse Application**:
   ```bash
   gcloud app browse
   ```
