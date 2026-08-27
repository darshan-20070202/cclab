# ==============================================================================
# Experiment 8: Dockerfile for Python Application
# Course: CS4V51 Cloud Computing Laboratory
# ==============================================================================

# 1. Base image from Docker Hub official repository
FROM python:latest

# 2. Metadata labels
LABEL maintainer="Cloud Computing Lab"
LABEL description="First Python Docker Container"

# 3. Copy application script from host to container root
COPY main.py /

# 4. Command to execute upon container startup
CMD [ "python", "./main.py" ]
