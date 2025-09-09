# Hello AI FastAPI App

## Requirements

- Docker Desktop
- Python 3.11+
- GitHub Copilot (optional)

## Build Docker Image

```bash
docker build -t hello-ai:1 .

Run Container
docker run --rm -p 8000:8000 hello-ai:1


Test API:
Open a browser and go to:

http://localhost:8000/health

or

curl -s http://localhost:8000/health

# {"status":"ok","greeting":"Hello AI"}



---

## **🔟 GitHub Integration in VS Code**

1. Sign in to GitHub in VS Code.  
2. Initialize Git:

```bash
git init
git add .
git commit -m "Initial commit: Hello AI FastAPI app with Dockerfile"

3.Push to GitHub:

git branch -M main
git remote add origin <your-github-repo-url>
git push -u origin main

