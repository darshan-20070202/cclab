# Experiment 4: Google App Engine Application Configuration and Entrypoint
# File: main.py (Alternative WSGI app for Python runtime)

import os
from http.server import SimpleHTTPRequestHandler
import socketserver

PORT = 8080

def application(environ, start_response):
    """WSGI Entrypoint for Google App Engine Python Runtime"""
    status = '200 OK'
    headers = [('Content-Type', 'text/html; charset=utf-8')]
    start_response(status, headers)
    
    html_content = """
    <!DOCTYPE html>
    <html>
    <head>
        <title>Hello, Cloud World!</title>
        <style>
            body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 50px; background: #eef2f7; }
            .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); max-width: 600px; }
            h1 { color: #1a73e8; }
        </style>
    </head>
    <body>
        <div class="card">
            <h1>Hello, Google App Engine!</h1>
            <p>This web application is successfully launched via GAE Launcher / Google Cloud SDK.</p>
            <p><strong>Status:</strong> Running live on GCP App Engine Environment.</p>
        </div>
    </body>
    </html>
    """
    return [html_content.encode('utf-8')]

if __name__ == "__main__":
    print(f"Starting local preview server on port {PORT}...")
    with socketserver.TCPServer(("", PORT), SimpleHTTPRequestHandler) as httpd:
        httpd.serve_forever()
