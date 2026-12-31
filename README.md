# Project-05: Java Application CI/CD Using Jenkins, Maven, SonarQube, Helm & Argo CD

## 1. Project Overview

This project demonstrates an end-to-end CI/CD pipeline for a Java Spring Boot application using Jenkins, Maven, SonarQube, Docker, Kubernetes, Helm and Argo CD.

The main objective is to automate application building, testing, code quality analysis, Docker image creation, image publishing and GitOps-based Kubernetes deployment.

Jenkins is responsible for Continuous Integration (CI), while Argo CD manages Continuous Deployment (CD) using the GitOps approach.

## 2. Project Objectives

- Build and package a Java application using Maven.
- Automate unit testing.
- Integrate SonarQube for static code analysis.
- Implement Docker multi-stage builds.
- Build and push versioned Docker images.
- Create reusable Helm charts.
- Deploy the application to Kubernetes.
- Implement GitOps-based deployment using Argo CD.
- Manage application configuration and secrets securely.
- Implement rolling updates and rollback.
- Monitor application health, resources and logs.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Application development |
| Spring Boot | Java application framework |
| Maven | Build and dependency management |
| JUnit | Unit testing |
| Jenkins | Continuous Integration |
| SonarQube | Code quality analysis |
| Docker | Containerization |
| Docker Hub | Container image registry |
| Kubernetes | Container orchestration |
| Helm | Kubernetes package management |
| Argo CD | GitOps-based Continuous Deployment |
| Git & GitHub | Source code and version control |
| Minikube | Local Kubernetes cluster |
| PowerShell | Command-line operations |
| kubectl | Kubernetes management |

## 4. Application Architecture

The application follows a containerized deployment architecture.

**Java Application → Docker Container → Kubernetes**

### CI/CD Architecture

```text
              Developer
                  |
                  v
                GitHub
                  |
                  v
                Jenkins
                  |
                  v
             Maven Build
                  |
                  v
              Unit Tests
                  |
                  v
              SonarQube
                  |
                  v
             Quality Gate
                  |
                  v
             Docker Build
                  |
                  v
          Docker Hub Registry
                  |
                  v
          Update Helm Values
                  |
                  v
             GitHub Commit
                  |
                  v
               Argo CD
                  |
                  v
              Kubernetes
                  |
                  v
          Java Application
```

## 5. Repository Structure

```text
Project-05-HabitApp/
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   │
│   └── test/
│       └── java/
│
├── helm/
│   └── habitapp/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
│           ├── deployment.yaml
│           ├── service.yaml
│           ├── configmap.yaml
│           ├── secret.yaml
│           └── ingress.yaml
│
├── Dockerfile
├── .dockerignore
├── Jenkinsfile
├── pom.xml
└── README.md
```

## 6. Project Implementation

### Step 1: Java Application

The provided HabitApp Java application is used as the application source.

Application requirements:

- Java 21 compatibility.
- Maven-based build.
- Unit tests.
- Application runs on port 8080.
- Container-compatible configuration.

### Step 2: Maven Build and Test

Maven is used to compile, test and package the application.

Commands:

```bash
mvn clean compile
mvn test
mvn clean package
```

Expected result:

- Successful compilation.
- Unit tests executed successfully.
- Executable JAR generated under the `target` directory.

### Step 3: SonarQube Integration

SonarQube is integrated with Jenkins to perform static code analysis.

The pipeline performs:

- Source code analysis.
- Bug detection.
- Vulnerability analysis.
- Code smell detection.
- Quality Gate evaluation.

The pipeline should proceed to Docker image creation only after the required quality validation succeeds.

### Step 4: Docker Containerization

A multi-stage Dockerfile is used to build and package the Java application.

Docker requirements:

- Java runtime image.
- Multi-stage build.
- Non-root container execution.
- Minimal runtime image.
- No hardcoded credentials.
- `.dockerignore` to exclude unnecessary files.

Build the Docker image:

```bash
docker build -t habitapp:latest .
```

Run the container:

```bash
docker run -d -p 8080:8080 --name habitapp-container habitapp:latest
```

Verify the container:

```bash
docker ps
docker logs habitapp-container
```

### Step 5: Container Registry

Docker images are tagged with meaningful versions, such as the Git commit SHA or Jenkins build number.

Example:

```text
docker.io/<dockerhub-username>/habitapp:<build-number>
```

The Jenkins pipeline builds and pushes the image to Docker Hub using securely stored Jenkins credentials.

### Step 6: Helm Chart

A reusable Helm chart is created to manage the Kubernetes deployment.

The Helm chart manages:

- Deployment.
- Service.
- ConfigMap.
- Secret configuration.
- Resource requests and limits.
- Readiness probe.
- Liveness probe.
- Replica configuration.
- Application image and tag.

Helm deployment command:

```bash
helm upgrade --install habitapp ./helm/habitapp
```

Check Helm release:

```bash
helm list
helm status habitapp
```

### Step 7: Kubernetes Deployment

The application is deployed to a Kubernetes cluster using Helm.

Kubernetes configuration includes:

- Multiple application replicas.
- Kubernetes Service.
- Readiness and liveness probes.
- Resource requests and limits.
- Rolling update strategy.
- Application configuration.

Verification commands:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
kubectl describe deployment habitapp
```

Check application logs:

```bash
kubectl logs -l app.kubernetes.io/name=habitapp
```

### Step 8: Argo CD GitOps Deployment

Argo CD is configured to monitor the GitHub repository containing the Helm deployment configuration.

Deployment workflow:

1. Jenkins builds and tests the Java application.
2. SonarQube performs code quality analysis.
3. Jenkins builds and pushes the Docker image.
4. Jenkins updates the image tag in Helm `values.yaml`.
5. Jenkins commits and pushes the deployment configuration change to GitHub.
6. Argo CD detects the Git change.
7. Argo CD synchronizes the desired state with Kubernetes.
8. Kubernetes deploys the updated application.

Argo CD manages deployment synchronization without Jenkins directly deploying the application using `kubectl`.

### Step 9: Jenkins CI Pipeline

The Jenkins Declarative Pipeline automates the CI process.

Pipeline stages:

1. Checkout source code.
2. Maven build.
3. Unit testing.
4. SonarQube analysis.
5. Quality Gate validation.
6. Docker image build.
7. Image versioning.
8. Push image to Docker Hub.
9. Update Helm image tag.
10. Commit deployment configuration to GitHub.

Jenkins credentials are used for secure access to Docker Hub, GitHub and SonarQube.

### Step 10: Deployment and Rollback

Kubernetes rolling updates are used to deploy new application versions.

Check rollout status:

```bash
kubectl rollout status deployment/habitapp
```

View rollout history:

```bash
kubectl rollout history deployment/habitapp
```

Rollback to the previous revision:

```bash
kubectl rollout undo deployment/habitapp
```

For GitOps-managed deployments, the preferred rollback method is to revert the previous image-tag change in GitHub and allow Argo CD to synchronize the desired state.

### Step 11: Monitoring and Logging

Application and Kubernetes health are monitored using Kubernetes and Argo CD.

Useful commands:

```bash
kubectl get pods -o wide
kubectl get deployments
kubectl top pods
kubectl top nodes
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl logs <pod-name>
```

Argo CD provides visibility into:

- Application health.
- Synchronization status.
- Deployment resources.
- Git repository changes.

## 7. Security Implementation

Basic DevOps security practices are followed:

- Jenkins credentials are stored in Jenkins Credentials Manager.
- No passwords or tokens are committed to GitHub.
- Docker containers run as a non-root user.
- Kubernetes Secrets are used for sensitive configuration.
- Application configuration is externalized.
- Docker images use versioned tags.
- Kubernetes resource requests and limits are configured.
- Jenkins handles CI, while Argo CD manages CD.

## 8. Application Access

| Component | Access |
|---|---|
| Java Application | http://localhost:8080 |
| Jenkins | http://localhost:8081 |
| SonarQube | [SonarQube URL] |
| Argo CD | [Argo CD URL] |
| Docker Hub | [Docker Hub Repository] |
| GitHub | https://github.com/Vennilavanguvi/HabitApp |

*Update the URLs according to the actual running services and deployment configuration.*

## 9. Expected Results

After successful implementation:

- Java application builds successfully using Maven.
- Unit tests execute successfully.
- SonarQube analyzes the application.
- Quality Gate validation is performed.
- Docker image builds successfully.
- Versioned Docker image is pushed to Docker Hub.
- Helm manages Kubernetes deployment configuration.
- Kubernetes runs the application with the configured replicas.
- Jenkins automatically updates the Helm image tag.
- Argo CD detects Git changes and synchronizes the deployment.
- Application health and logs can be monitored.
- Previous working versions can be restored through rollback.

## 10. Screenshots and Evidence

The following evidence should be included in the project submission:

| No. | Evidence |
|---|---|
| 1 | Java application running |
| 2 | Successful Maven build |
| 3 | Maven unit test results |
| 4 | SonarQube analysis |
| 5 | SonarQube Quality Gate |
| 6 | Docker image build |
| 7 | Docker Hub versioned image |
| 8 | Helm chart structure |
| 9 | Successful Helm deployment |
| 10 | Kubernetes pods and services |
| 11 | Jenkins pipeline success |
| 12 | Argo CD application health |
| 13 | Argo CD synchronization |
| 14 | Application accessible through browser |
| 15 | Kubernetes rollout and rollback evidence |
| 16 | Kubernetes logs and resource monitoring |

## 11. Conclusion

This project demonstrates the implementation of an automated CI/CD pipeline for a Java Spring Boot application using modern DevOps tools.

Jenkins automates the Continuous Integration process, including Maven builds, testing, SonarQube analysis and Docker image publishing.

Helm manages Kubernetes deployment configuration, while Argo CD implements GitOps-based Continuous Deployment by continuously synchronizing the Kubernetes cluster with the desired state stored in GitHub.

The project demonstrates practical knowledge of Java application containerization, CI/CD automation, Kubernetes orchestration, Helm packaging, GitOps deployment, security practices and application monitoring.

---

**Project:** Project-05 – Java Application CI/CD

**Application:** HabitApp

**Repository:** https://github.com/Vennilavanguvi/HabitApp.git

**CI Tool:** Jenkins

**CD Tool:** Argo CD

**Container Registry:** Docker Hub

**Orchestration:** Kubernetes

**Packaging:** Helm