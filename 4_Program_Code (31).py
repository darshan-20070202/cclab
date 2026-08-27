#!/usr/bin/env python3
# ==============================================================================
# Experiment 8: Python Application for Docker Containerization
# File: main.py
# Course: CS4V51 Cloud Computing Laboratory
# ==============================================================================

import sys
import platform

def main():
    print("========================================")
    print("         Docker is magic!               ")
    print("========================================")
    print(f"Python Version : {platform.python_version()}")
    print(f"OS Platform    : {platform.system()} {platform.release()}")
    print("Application executed successfully inside container.")

if __name__ == "__main__":
    main()
