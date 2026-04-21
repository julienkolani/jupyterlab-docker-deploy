# JupyterLab Docker Deploy

A single-command JupyterLab deployment using Docker Compose. The setup includes a custom Dockerfile for building a JupyterLab image with a pre-defined Python environment, user management configuration, and persistent storage for notebooks and data.

## Features

- One-command JupyterLab startup via Docker Compose
- Custom Dockerfile with configurable Python package requirements
- Persistent volume for notebook storage
- User management through Docker Compose environment variables

## Tech Stack

- Docker
- Docker Compose
- JupyterLab
- Python 3

## Setup

1. Build and start the container:
   ```bash
   docker compose up -d --build
   ```
2. Access JupyterLab in your browser at `http://localhost:8888`.
3. To stop the service:
   ```bash
   docker compose down
   ```

To add Python packages, edit `requirements.txt` and rebuild the image.
