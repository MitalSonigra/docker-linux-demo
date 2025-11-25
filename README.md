# --- 1. Project Setup ---
echo "Creating project directory 'devops-linux-docker-demo' and navigating into it..."
mkdir devops-linux-docker-demo
cd devops-linux-docker-demo || exit 1

# --- 2. Create Dockerfile ---
echo "Creating Dockerfile..."
cat << 'EOF_DOCKERFILE' > Dockerfile
FROM ubuntu:22.04
LABEL maintainer="mital_sonigra"

# Install necessary utilities
RUN apt-get update && apt-get install -y curl tree nano git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY basic_commands.sh .
RUN chmod +x basic_commands.sh

# Command to run the script when the container starts
CMD ["./basic_commands.sh"]
EOF_DOCKERFILE

# --- 3. Create basic_commands.sh ---
echo "Creating basic_commands.sh..."
cat << 'EOF_SCRIPT' > basic_commands.sh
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
EOF_SCRIPT

# --- 4. Set Execute Permission for the script ---
echo "Setting execute permission for basic_commands.sh..."
chmod +x basic_commands.sh

# --- 5. Create README.md ---
echo "Creating README.md..."
cat << 'EOF_README' > README.md
#  DevOps: Docker + Linux + Git Assignment

This project demonstrates the use of **Docker** to execute a set of fundamental **Linux commands** within a container. It serves as a hands-on exercise to solidify understanding of **Docker, Git, Linux basics, and the DevOps workflow.**

---

##  Project Files

| File | Purpose |
| :--- | :--- |
| `Dockerfile` | Defines the environment and steps to **build the Docker image**. |
| `basic_commands.sh` | A **shell script** containing the Linux commands to be run inside the container. |
| `README.md` | This documentation file for the assignment. |

---

##  Five Essential DevOps Concepts (Simplified)

1.  **Continuous Integration (CI)**
    * **What it is:** Automatically tests and builds code whenever developers push updates to the main repository.
    * **Goal:** Catch integration bugs early.

2.  **Continuous Deployment (CD)**
    * **What it is:** Automatically deploys new, tested versions of the application to staging or production environments.
    * **Goal:** Rapid, reliable delivery to users.

3.  **Infrastructure as Code (IaC)**
    * **What it is:** Managing and provisioning infrastructure (servers, networks, containers) using configuration files (code) instead of manual setup.
    * **Example Tools:** `Dockerfile`, **Terraform**, **Ansible**.
    * **Goal:** Consistency and repeatability.

4.  **Containerization**
    * **What it is:** Using tools like **Docker** to package an application with *all* its dependencies (libraries, configuration) so it runs identically on any system, regardless of the host OS.
    * **Goal:** Solve the "it works on my machine" problem.

5.  **Monitoring & Logging**
    * **What it is:** Tracking application performance, system health, and generating detailed records (logs) to quickly detect and diagnose problems in a running application.
    * **Example Tools:** **Grafana**, **Prometheus**, **ELK Stack**, **CloudWatch**.
    * **Goal:** Maintain system reliability and performance.

---

## ✅Assignment Completion Steps

### Step 1: Project Setup

```bash
mkdir devops-linux-docker-demo
cd devops-linux-docker-demo
```

### Step 2: Dockerfile Content

This file creates a Docker image based on Ubuntu, installs necessary utilities, copies the script, and sets it as the container's execution command.

```dockerfile
FROM ubuntu:22.04
LABEL maintainer="mital_sonigra"
# ... rest of the Dockerfile content ...
```

### Step 3: basic_commands.sh Content

This script contains the Linux commands that will be executed when the container runs.

```bash
#!/bin/bash
# ... rest of the script content ...
```

### Step 4 & 5: Grant Execute Permission and Docker Commands

This shows the steps to prepare and execute the Docker container.

```bash
# Give execute permission locally (Step 4)
chmod +x basic_commands.sh

# Docker Commands Used (Build and Run)
docker build -t docker-linux-demo:latest .
docker run --rm docker-linux-demo:latest
```

### Step 6: Docker Commands (Pushing to DockerHub)

```bash
docker login
docker tag docker-linux-demo:latest MitalSonigra/docker-linux-demo:latest
docker push MitalSonigra/docker-linux-demo:latest
```

### Step 7: Git Commands

```bash
git init
git add .
git commit -m "Initial commit - DevOps assignment"
git branch -M main
git remote add origin [https://github.com/MitalSonigra/devops-linux-docker-demo.git](https://github.com/MitalSonigra/devops-linux-docker-demo.git)
git push -u origin main
```

---

##  Final Links

| Resource | URL |
| :--- | :--- |
| **Public GitHub Repository** | `https://github.com/MitalSonigra/devops-linux-docker-demo` |
| **Public DockerHub Image** | `https://hub.docker.com/r/mitalsonigra/docker-linux-demo` |
EOF_README
