# Day 21-b: GitHub Actions + Docker CI

## Goal
Build a Docker image of a small FastAPI app on every push to `main`, run the container, and test it.

Code repo: https://github.com/Sk-Minhaj/github-actions-practice-

## App files (inside `app/`)
- `main.py`: FastAPI app with `/` and `/health` routes
- `requirements.txt`: `fastapi`, `uvicorn`
- `Dockerfile`:
```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
```

## Workflow (`.github/workflows/docker_setup.yml`)
```yaml
name: Docker-Ci

on:
  push:
    branches: ["main"]

jobs:
  docker-build:
    runs-on: ubuntu-24.04
    steps:
      - name: Checkout/Clone Repository
        uses: actions/checkout@v7

      - name: Build docker image
        run: docker build -t devops-app ./app

      - name: Run docker container
        run: docker run -d -p 7000:8000 --name devops-app devops-app

      - name: Test the container
        run: |
          sleep 5
          curl -f http://localhost:7000/health
```

## How it works
1. `checkout` copies the repo (main branch) to the runner.
2. `docker build ... ./app` uses the `app` folder as build context and builds the image.
3. `docker run -d -p 7000:8000` starts the container in the background (runner port 7000 -> container port 8000).
4. `curl -f` calls `/health`. If the app does not answer, the step fails.

## Result
Run #1 passed in 24s. The test step printed `{"Status":"Ok"}`.

## What I learned
- `requirements.txt` is the list of packages the container needs. A container is an empty machine, so it must install them.
- `docker run` without `-d` never ends for a web server, so the pipeline would hang. `-d` runs it in the background.
- `curl -f` makes the step fail on a bad response. Without `curl`, the URL alone is treated as a command (exit code 127).
- Create Dockerfile and requirements.txt first, the workflow last, otherwise the first run fails.
- GitHub-hosted runners are temporary VMs, so nothing needs cleanup after the job.