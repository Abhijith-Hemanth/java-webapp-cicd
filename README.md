
# Java Web Application CI/CD Pipeline using Jenkins, Docker & GitHub Webhooks

## Project Overview

This project demonstrates a complete Continuous Integration and Continuous Deployment (CI/CD) pipeline for a Java web application.

Whenever code is pushed to GitHub, a GitHub Webhook automatically triggers Jenkins. Jenkins then builds the Java application using Maven, creates a Docker image, pushes the image to Docker Hub, and deploys the latest version as a Docker container.

---

## Architecture

```
Developer
    │
    ▼
GitHub Repository
    │
    ▼
GitHub Webhook
    │
    ▼
Jenkins Pipeline
    │
    ├── Maven Build
    ├── Docker Image Build
    ├── Docker Hub Push
    └── Docker Container Deployment
    │
    ▼
Java Web Application
```

---

## Technologies Used

- Java
- Maven
- Jenkins
- Docker
- Docker Hub
- Git
- GitHub
- GitHub Webhooks
- Amazon EC2 (Amazon Linux 2023)

---

## CI/CD Workflow

1. Developer pushes code to GitHub.
2. GitHub Webhook automatically triggers Jenkins.
3. Jenkins pulls the latest source code.
4. Maven compiles and packages the application.
5. Docker builds a new image.
6. Docker image is pushed to Docker Hub.
7. Existing container is stopped and removed.
8. A new container is started using the latest Docker image.
9. The updated application becomes available automatically.

---

## Project Structure

```
java-webapp-cicd/
│
├── Jenkinsfile
├── Dockerfile
├── pom.xml
├── README.md
└── src/
```

---

## Jenkins Pipeline Stages

- Maven Build
- Docker Build
- Docker Push
- Deploy Container

---

## Docker Image

Repository:

```
docker.io/abhijithhemanth/java-webapp-cicd
```

Image tags are automatically generated using the Jenkins build number.

Example:

```
Build #1 → Image Tag :1
Build #2 → Image Tag :2
Build #3 → Image Tag :3
```

---

## Features

- Automated CI/CD pipeline
- Pipeline as Code using Jenkinsfile
- GitHub Webhook integration
- Automatic Docker image creation
- Automatic Docker Hub push
- Automatic deployment after every commit
- Versioned Docker images
- Zero manual deployment steps after code push

---

## How to Run

### Clone the repository

```bash
git clone https://github.com/Abhijith-Hemanth/java-webapp-cicd.git
```

### Build the application

```bash
mvn clean package
```

### Build Docker image

```bash
docker build -t java-webapp-cicd .
```

### Run Docker container

```bash
docker run -d -p 9090:8080 java-webapp-cicd
```

Open:

```
http://<SERVER_PUBLIC_IP>:9090
```
---

## Author

**Abhijith Hemanth**

GitHub: https://github.com/Abhijith-Hemanth