#!/bin/bash
# Activate virtual environment and run the FastAPI application with uvicorn
source .venv/bin/activate
uvicorn main:app --reload --port 20000