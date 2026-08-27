# Experiment 4: Result and Output

## Deployment Terminal Logs (`gcloud app deploy`)
```text
$ gcloud app deploy --project my-cloud-lab-project-2026
Services to deploy:
descriptor:      [/home/student/gae-project/app.yaml]
source:          [/home/student/gae-project]
target project:  [my-cloud-lab-project-2026]
target service:  [default]
target version:  [20260827t093012]
target url:      [https://my-cloud-lab-project-2026.uc.r.appspot.com]

Do you want to continue (Y/n)? Y
Beginning deployment of service [default]...
Uploading 3 files to Google Cloud Storage...
File upload done.
Updating service [default]...
Setting traffic split for service [default]...
Done.
Deployed service [default] to [https://my-cloud-lab-project-2026.uc.r.appspot.com]
```

## Launch & Verification (`gcloud app browse`)
```text
$ gcloud app browse
Opening [https://my-cloud-lab-project-2026.uc.r.appspot.com] in default browser.

Browser Output:
=====================================================
Hello, world!
This is a simple static HTML file that will be served from Google App Engine.
=====================================================
```

## Result
The web application was structured with `app.yaml` descriptors, tested, and deployed to Google App Engine using the Google Cloud SDK and launched successfully.
