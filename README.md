# DevOps – Docker + Linux + Git Assignment

This project demonstrates basic Linux command execution inside a Docker container.

##  Files in This Project
| File | Purpose |
|------|--------|
| Dockerfile | Builds the Docker image |
| basic_commands.sh | Runs basic Linux commands |
| README.md | Documentation for the assignment |

---

## 1. Five DevOps Concepts
1. Continuous Integration (CI)  
2. Continuous Deployment (CD)  
3. Infrastructure as Code (IaC)  
4. Containerization  
5. Monitoring & Logging  

---

## 2. Docker Commands Used

```bash
docker build -t devops-linux-demo .
docker run --rm devops-linux-demo
docker tag devops-linux-demo herdockerhubusername/devops-linux-demo
docker push herdockerhubusername/devops-linux-demo

