
# Automated Deployment Project

A practical CI/CD project that automates the build and testing of a Flask web application using Jenkins and Docker, with Terraform configuration for AWS EC2 infrastructure.

## Architecture

GitHub → Jenkins → Docker Build → Health Check → AWS EC2 Deployment

## Technologies Used

- AWS EC2
- Terraform
- Jenkins
- Docker
- Python Flask
- Git and GitHub
- Amazon Linux 2023

## Project Structure

```text
automated_deployment_project/
├── app/
│   ├── app.py
│   ├── requirements.txt
│   ├── static/
│   │   └── style.css
│   └── templates/
│       └── index.html
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── security_group.tf
│   ├── ec2.tf
│   ├── key_pair.tf
│   └── outputs.tf
├── Dockerfile
├── Jenkinsfile
├── README.md
└── .gitignore
```

## CI/CD Pipeline

1. Jenkins checks out source code from GitHub.
2. Docker builds the Flask application image.
3. Jenkins starts a temporary container.
4. Jenkins tests the application health endpoint.
5. If an EC2 public IP is provided, Jenkins transfers the Docker image to EC2.
6. The application is started on EC2 using Docker.

## Application Endpoints

| Endpoint | Description |
|---|---|
| `/` | Application homepage |
| `/health` | Application health check |

## Local Docker Deployment

Build the Docker image:

```bash
docker build -t automated-deployment-app .
```

Run the application:

```bash
docker run -d -p 5002:5000 --name automated-app automated-deployment-app
```

Open the application:

http://localhost:5002

Health check:

http://localhost:5002/health

## Terraform Infrastructure

Terraform configuration is prepared to provision:

- AWS EC2 instance
- AWS security group
- SSH key pair
- Docker installation through EC2 user data

AWS Region: `us-east-1`

## Project Status

- [x] Flask application created
- [x] Docker image built successfully
- [x] Docker container tested locally
- [x] Application health check passed
- [x] Jenkins CI pipeline configured
- [x] Jenkins Build #6 successful
- [x] Terraform configuration prepared
- [x] GitHub repository configured
- [x] Conditional EC2 deployment stage added
- [ ] AWS EC2 provisioning
- [ ] End-to-end AWS deployment

## Author

**Jyotiprakash Khuntia**

GitHub: https://github.com/jyotics24
