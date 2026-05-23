# Java Docker App 🚀

![Java](https://img.shields.io/badge/Java-17-orange?style=for-the-badge&logo=openjdk)
![Docker](https://img.shields.io/badge/Docker-Containerized-blue?style=for-the-badge&logo=docker)
![Platform](https://img.shields.io/badge/Platform-Linux-black?style=for-the-badge&logo=linux)
![Status](https://img.shields.io/badge/Project-Learning-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

A simple Java application containerized using Docker.

This project helped me understand:
- Java compilation flow
- Docker images and containers
- Dockerfile instructions
- Build context
- Container lifecycle
- Running Java applications inside containers

---

# Project Structure

```bash
java-docker-app/
│
├── src/
│   └── Main.java
│
└── Dockerfile
```

---

# Technologies Used

- Java 17
- Docker
- Eclipse Temurin JDK

---

# Java Application

The app:
- Prints a startup message
- Keeps the container alive
- Logs output every 5 seconds

---

# Dockerfile

```dockerfile
FROM eclipse-temurin:17

WORKDIR /app

COPY src/ src/

RUN javac src/Main.java

RUN jar cfe app.jar Main -C src .

CMD ["java", "-jar", "app.jar"]
```

---

# Build Docker Image

```bash
docker build -t simple-java-docker-app .
```

---

# Run Container

```bash
docker run simple-java-docker-app
```

---

# Expected Output

```bash
Java Docker App Running 🚀
Container is alive...
Container is alive...
```

---

# Key Learnings

## Java Compilation Flow

```text
Main.java → Main.class → app.jar
```

## Docker Concepts Learned

- Docker build context
- Base images
- COPY instruction
- RUN vs CMD
- Container lifecycle
- Layer caching
- Troubleshooting Docker errors

---

# Errors Faced & Fixes

## 1. Missing Build Context

Error:

```bash
docker build requires 1 argument
```

Fix:

```bash
docker build -t simple-java-docker-app .
```

Added `.` for current directory build context.

---

## 2. OpenJDK Image Not Found

Error:

```bash
openjdk:17 not found
```

Fix:

Used:

```dockerfile
FROM eclipse-temurin:17
```

---

## 3. Docker COPY Failed

Error:

```bash
COPY failed: src/ not found
```

Cause:
- Running docker build inside `src/`

Fix:
- Run build command from project root directory.

---

## 4. Java File Naming Error

Error:

```bash
class Main is public, should be declared in a file named Main.java
```

Fix:
- Renamed `main.java` → `Main.java`

---

## 📸 Screenshots

### Running Containers
![Docker PS](screenshots/docker-ps-output.png)

### Java  App Running
![Java App](screenshots/java-running.png)

# Future Improvements

- Multi-stage Docker builds
- Spring Boot integration
- Docker Compose
- CI/CD with GitHub Actions
- Deploy to AWS EC2

---

# Author
**Disha Rajpoot**
Built while learning Docker and Cloud Engineering ☁️
