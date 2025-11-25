# DevOps – Docker + Linux + Git Assignment

This project demonstrates how to use **Docker** to run basic **Linux commands** inside a container.  
It helped in learning **Docker, Git, Linux basics, and DevOps workflow** through hands-on practice.

---

##  Project Files

| File | Purpose |
|------|--------|
| `Dockerfile` | Builds the Docker image |
| `basic_commands.sh` | Runs basic Linux commands inside Docker |
| `README.md` | Documentation for the assignment |

---

##  1. Five DevOps Concepts (In Simple Words)

### 1) Continuous Integration (CI)  
Automatically tests and builds code whenever developers push updates to the repository.

### 2) Continuous Deployment (CD)  
Automatically deploys new versions of the application to staging/production.

### 3) Infrastructure as Code (IaC)  
Managing infrastructure (servers, containers) using code instead of manual setup — e.g., Dockerfile, Terraform.

### 4) Containerization  
Using Docker to package applications with their dependencies so they run the same on any system.

### 5) Monitoring & Logging  
Tracking performance using tools like Grafana, Prometheus, ELK, CloudWatch to detect problems quickly.

---

## 2. How I Completed This Assignment (All Steps Included)

Step 1: Create project folder

mkdir devops-linux-docker-demo
cd devops-linux-docker-demo


Step 2: Create Dockerfile
FROM ubuntu:22.04
LABEL maintainer="mital_sonigra"
RUN apt-get update && apt-get install -y curl tree nano git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY basic_commands.sh .
RUN chmod +x basic_commands.sh
CMD ["./basic_commands.sh"]


Step 3: Create basic_commands.sh
#!/bin/bash
echo "===== Linux Commands Demo ====="
echo "Current user: mital_sonigra"
whoami
echo "Current directory:"
pwd
echo "Files:"
ls -lah
echo "Date & Time:"
date
echo "OS Info:"
cat /etc/os-release
echo "Disk Usage:"
df -h
echo "Top 5 CPU Processes:"
ps aux --sort=-%cpu | head -n 5
echo "===== Demo Finished ====="

Step 4: Give execute permission

chmod +x basic_commands.sh


Step 6 :Docker Commands Used

docker build -t docker-linux-demo:latest .
docker run --rm docker-linux-demo:latest
docker login
docker tag docker-linux-demo:latest MitalSonigra/docker-linux-demo:latest
docker push MitalSonigra/docker-linux-demo:latest



Step7. Git Commands Used

git init
git add .
git commit -m "Initial commit - DevOps assignment"
git branch -M main
git remote add origin https://github.com/MitalSonigra/devops-linux-docker-demo.git
git push -u origin main

Step8. Final  Links

Public GitHub Repository:  
https://github.com/MitalSonigra/devops-linux-docker-demo  

Public DockerHub Image:  
https://hub.docker.com/r/mitalsonigra/docker-linux-demo
















