# Cloud-Native CI/CD Platform on AWS (DevSecOps + GitOps)

![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC)
![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-D24939)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED)
![Kubernetes](https://img.shields.io/badge/Kubernetes-EKS-326CE5)
![Argo CD](https://img.shields.io/badge/ArgoCD-GitOps-EF7B4D)
![Trivy](https://img.shields.io/badge/Trivy-DevSecOps-1904DA)
![Prometheus](https://img.shields.io/badge/Prometheus-Monitoring-E6522C)
![Grafana](https://img.shields.io/badge/Grafana-Observability-F46800)

An end-to-end cloud-native CI/CD platform on AWS that automates infrastructure provisioning, application testing, vulnerability scanning, container image management, Kubernetes deployment, monitoring and Git-based rollback.

The project integrates Terraform, Jenkins, Docker, Trivy, Amazon ECR, Amazon EKS, Argo CD, Prometheus and Grafana to demonstrate practical DevOps, DevSecOps and GitOps workflows.

---

## Table of Contents

- [Overview](#overview)
- [Real-World Use Case](#real-world-use-case)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Project Repositories](#project-repositories)
- [AWS Infrastructure](#aws-infrastructure)
- [CI/CD Pipeline](#cicd-pipeline)
- [DevSecOps Implementation](#devsecops-implementation)
- [GitOps Continuous Deployment](#gitops-continuous-deployment)
- [Application Deployment](#application-deployment)
- [Monitoring and Observability](#monitoring-and-observability)
- [Rollback and Scaling](#rollback-and-scaling)
- [Testing and Validation](#testing-and-validation)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Security Practices](#security-practices)
- [Project Achievements](#project-achievements)
- [Cost and Resource Cleanup](#cost-and-resource-cleanup)
- [Screenshots](#screenshots)
- [Known Limitations](#known-limitations)
- [Future Enhancements](#future-enhancements)
- [Learning Outcomes](#learning-outcomes)
- [Author](#author)

---

## Overview

| Component | Details |
|---|---|
| Cloud Provider | Amazon Web Services |
| Region | Mumbai (ap-south-1) |
| Infrastructure as Code | Terraform |
| Continuous Integration | Jenkins |
| Continuous Deployment | Argo CD |
| Security Scanning | Trivy |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Container Orchestration | Amazon EKS |
| Application | Python Flask REST API |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Deployment Strategy | GitOps |
| Project Status | Implemented, tested and cleaned up |

## Real-World Use Case

Organizations require reliable and repeatable methods to release applications without manually configuring infrastructure or deploying every application update.

This project demonstrates how developers can push application code to GitHub and trigger an automated pipeline that tests the application, scans dependencies and container images, publishes approved images to a private registry and deploys them to Kubernetes through GitOps.

### Business Benefits

| Benefit | Description |
|---|---|
| Faster releases | Automated build, test and deployment workflows |
| Improved security | Vulnerability scanning before image publication |
| Repeatability | Infrastructure provisioned using Terraform |
| Reduced manual errors | Automated GitOps synchronization |
| Version control | Deployment configuration maintained in Git |
| Recovery | Application rollback through Git revert |
| Observability | Application and infrastructure monitoring |
| Cost management | Controlled infrastructure lifecycle and cleanup |

## Architecture

![AWS CI/CD Architecture](docs/aws-cicd-architecture.png)

The architecture consists of three major workflows:

- CI and DevSecOps: GitHub, Jenkins, Docker, Trivy and Amazon ECR.
- CD and GitOps: GitHub GitOps repository, Argo CD and Amazon EKS.
- Observability: Prometheus and Grafana.

Jenkins runs on an EC2 instance in a public subnet, while EKS worker nodes run in private subnets across two Availability Zones.

The application is exposed through an internet-facing Classic Load Balancer created by the Kubernetes LoadBalancer Service.

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure provisioning |
| Git and GitHub | Source code and configuration management |
| Jenkins | Continuous integration |
| Python Flask | Application development |
| Pytest | Automated unit testing |
| Docker | Container image creation |
| Trivy | Filesystem and image vulnerability scanning |
| Amazon ECR | Private container registry |
| Amazon EKS | Managed Kubernetes cluster |
| Kubernetes | Application orchestration |
| Argo CD | GitOps continuous deployment |
| Helm | Kubernetes package management |
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| AWS CLI | AWS resource management |
| kubectl | Kubernetes administration |

## Project Repositories

The project uses three separate GitHub repositories to separate application code, infrastructure and deployment configuration.

| Repository | Responsibility |
|---|---|
| [devops-infra](https://github.com/berlinjaish/devops-infra) | Terraform infrastructure and project documentation |
| [devops-app](https://github.com/berlinjaish/devops-app) | Flask application, Dockerfile, tests and Jenkins pipeline |
| [devops-gitops](https://github.com/berlinjaish/devops-gitops) | Kubernetes manifests, Argo CD configuration and Grafana dashboard |

## AWS Infrastructure

### 1. Virtual Private Cloud

| Configuration | Value |
|---|---|
| VPC Name | devops-vpc |
| VPC CIDR | 10.0.0.0/16 |
| Region | ap-south-1 |
| Availability Zones | 2 |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | 1 |
| NAT Gateway | 1 |
| DNS Hostnames | Enabled |

### Subnet Configuration

| Availability Zone | Subnet Type | CIDR |
|---|---|---|
| ap-south-1a | Public | 10.0.1.0/24 |
| ap-south-1b | Public | 10.0.2.0/24 |
| ap-south-1a | Private | 10.0.11.0/24 |
| ap-south-1b | Private | 10.0.12.0/24 |

### Network Design

- Public subnets provide internet connectivity through the Internet Gateway.
- Jenkins EC2 is deployed in the first public subnet.
- EKS worker nodes are deployed in private subnets.
- Private subnet outbound internet access is provided through a single NAT Gateway.
- Kubernetes subnet tags support public and internal load balancer discovery.
- Security groups control network access.

### 2. Terraform Remote State

| Configuration | Value |
|---|---|
| Backend | Amazon S3 |
| State Key | devops/terraform.tfstate |
| Region | ap-south-1 |
| Versioning | Enabled |
| Encryption | Enabled |
| Public Access | Blocked |
| State Locking | S3 native lockfile |
| Terraform Version | >= 1.10 |
| AWS Provider | ~> 5.0 |

The S3 backend was created separately before Terraform initialization.

Remote state provides centralized infrastructure state management, while state locking helps prevent concurrent modifications.

### 3. Jenkins EC2 Instance

| Configuration | Value |
|---|---|
| Instance Name | devops-jenkins |
| Instance Type | t3.medium |
| Operating System | Ubuntu Server 24.04 |
| Root Volume | 30 GiB gp3 |
| Subnet | Public subnet |
| Public IP | Elastic IP |
| Jenkins Port | 8080 |
| SSH Port | 22 |
| Instance Metadata | IMDSv2 required |
| IAM Role | devops-jenkins-role |

The EC2 user data script automatically installs:

- OpenJDK 21
- Docker
- Git
- AWS CLI v2
- Trivy
- Jenkins LTS

Jenkins and Docker services are configured during instance initialization.

### 4. IAM Configuration

The Jenkins EC2 instance uses an IAM instance profile rather than hardcoded AWS access keys.

| Component | Name |
|---|---|
| IAM Role | devops-jenkins-role |
| Instance Profile | devops-jenkins-profile |
| ECR Policy | AmazonEC2ContainerRegistryPowerUser |
| SSM Policy | AmazonSSMManagedInstanceCore |

The EKS Terraform module provisions the required cluster and worker node IAM resources.

### 5. Security Groups

| Service | Port | Access |
|---|---|---|
| Jenkins SSH | TCP 22 | Authorized IP CIDRs |
| Jenkins UI | TCP 8080 | Authorized IP CIDRs |
| Application Load Balancer Service | TCP 80 | Internet-facing application |
| EKS worker nodes | Managed rules | Cluster and workload communication |

Jenkins administrative access is restricted to configured IP addresses.

### 6. Amazon ECR

| Configuration | Value |
|---|---|
| Repository Name | devops-app |
| Repository Type | Private |
| Image Tag Mutability | Immutable |
| Scan on Push | Enabled |
| Encryption | AES-256 |
| Lifecycle Policy | Retain latest 10 images |
| Force Delete | Enabled for lab cleanup |

Container images are tagged using the Jenkins build number and Git commit hash.

Example:

    3-a4a892b

This provides traceability between application source code, pipeline builds and deployed container images.

### 7. Amazon EKS

| Configuration | Value |
|---|---|
| Cluster Name | devops-eks |
| Kubernetes Version | 1.35 |
| Node Group | EKS Managed Node Group |
| Worker Instance Type | t3.medium |
| Worker Operating System | Amazon Linux 2023 |
| Desired Nodes | 2 |
| Minimum Nodes | 2 |
| Maximum Nodes | 3 |
| Worker Subnets | Private |
| Public API Endpoint | Enabled |
| Availability Zones | 2 |

The EKS managed control plane provides Kubernetes cluster management, while the managed node group hosts application and supporting workloads.

## CI/CD Pipeline

Jenkins manages the continuous integration workflow.

### Pipeline Workflow

    Developer
        |
        v
    GitHub Application Repository
        |
        v
    Jenkins SCM Polling
        |
        v
    Checkout and Initialization
        |
        v
    Automated Unit Tests
        |
        v
    Trivy Filesystem Scan
        |
        v
    Docker Image Build
        |
        v
    Trivy Container Image Scan
        |
        v
    Push Image to Amazon ECR
        |
        v
    Update GitOps Repository
        |
        v
    Argo CD Synchronization
        |
        v
    Amazon EKS Application Deployment

### Pipeline Stages

| Stage | Responsibility |
|---|---|
| Checkout | Retrieve application source code |
| Init | Determine AWS registry and image version |
| Unit Tests | Execute Pytest tests |
| Trivy Filesystem Scan | Scan application dependencies |
| Docker Build | Build container image |
| Trivy Image Scan | Scan container vulnerabilities |
| Push to ECR | Publish approved container image |
| Update GitOps | Commit new image tag and application version |
| Post Actions | Logout and clean temporary build resources |

### Pipeline Automation

- Jenkins polls the GitHub application repository.
- Application changes trigger automated builds.
- Build failures prevent subsequent deployment stages.
- Concurrent pipeline executions are disabled.
- Build history is limited to the latest 10 builds.
- GitOps updates are committed using Jenkins-managed GitHub credentials.

## DevSecOps Implementation

Security scanning is integrated directly into the CI pipeline.

### Filesystem Security Scan

    trivy fs --no-progress --severity HIGH,CRITICAL --exit-code 1 .

The filesystem scan checks application dependencies for HIGH and CRITICAL vulnerabilities.

### Container Image Security Scan

    trivy image --no-progress --severity CRITICAL --ignore-unfixed --exit-code 1 IMAGE

The container image scan blocks images containing fixable CRITICAL vulnerabilities.

### Security Controls

- Pinned Python dependencies.
- Non-root application container.
- Immutable ECR image tags.
- Automated ECR scanning on push.
- Jenkins-managed GitHub credentials.
- EC2 IAM role-based AWS authentication.
- Pipeline failure on configured vulnerability thresholds.

### Negative Security Gate Test

A separate Jenkins test pipeline was created to validate that the security gate blocks vulnerable dependencies.

| Test | Result |
|---|---|
| Test Dependency | Django 2.2.0 |
| HIGH Vulnerabilities | 16 |
| CRITICAL Vulnerabilities | 6 |
| Total Matching Findings | 22 |
| Trivy Exit Code | 1 |
| Simulated Deployment Stage | Skipped |
| Jenkins Build Result | FAILURE |
| Security Gate Validation | PASSED |

The intentionally vulnerable dependency was used only in an isolated test job and was not deployed to Amazon EKS.

## GitOps Continuous Deployment

Argo CD continuously reconciles Kubernetes resources with the desired configuration stored in the GitOps repository.

### GitOps Workflow

1. Jenkins builds and scans the application.
2. The approved container image is pushed to Amazon ECR.
3. Jenkins updates the image tag and application version in the GitOps repository.
4. Argo CD detects the Git repository changes.
5. Argo CD synchronizes the Kubernetes manifests.
6. EKS worker nodes pull the required image from ECR.
7. Kubernetes performs the application rollout.
8. Application health is validated.

### Argo CD Configuration

| Configuration | Value |
|---|---|
| Application Name | devops-app |
| Namespace | argocd |
| Target Namespace | demo |
| Repository Branch | main |
| Manifest Path | k8s |
| Synchronization | Automated |
| Self-Healing | Enabled |
| Pruning | Enabled |
| Namespace Creation | Enabled |

The deployment repository acts as the source of truth for the application configuration.

## Application Deployment

The application is a lightweight Python Flask REST API running inside Docker containers on Amazon EKS.

### Application Endpoints

| Endpoint | Purpose |
|---|---|
| / | Application response and version |
| /health | Application health check |
| /metrics | Prometheus metrics |

### Kubernetes Namespaces

| Namespace | Responsibility |
|---|---|
| demo | Flask application workloads |
| argocd | GitOps deployment components |
| monitoring | Prometheus, Grafana and monitoring components |
| kube-system | Kubernetes system components |

### Deployment Configuration

| Configuration | Value |
|---|---|
| Deployment Name | devops-app |
| Desired Replicas | 2 |
| Container Port | 5000 |
| Service Type | LoadBalancer |
| Service Port | 80 |
| Readiness Probe | /health |
| Liveness Probe | /health |
| CPU Request | 50m |
| CPU Limit | 250m |
| Memory Request | 64Mi |
| Memory Limit | 128Mi |

The application was deployed across two worker nodes and exposed through an AWS Classic Load Balancer.

## Monitoring and Observability

The monitoring stack was installed using the kube-prometheus-stack Helm chart.

### Monitoring Components

| Component | Responsibility |
|---|---|
| Prometheus | Metrics collection and querying |
| Grafana | Dashboard visualization |
| Prometheus Operator | Monitoring resource management |
| ServiceMonitor | Application metrics discovery |
| Node Exporter | Worker node metrics |
| kube-state-metrics | Kubernetes resource metrics |
| Alertmanager | Alert management component |

### Application Metrics

The application exposes Prometheus-compatible metrics through the /metrics endpoint.

The ServiceMonitor is configured to scrape application metrics every 15 seconds.

### Grafana Dashboard

Dashboard Name: AWS DevOps - Application Monitoring

| Panel | Metric |
|---|---|
| Total Application Requests | Current scraped request counter sum |
| Application Request Rate | Requests per second |
| Healthy Application Pods | Successfully scraped application targets |
| Application CPU Usage | CPU consumption per pod |
| Application Memory Usage | Working set memory per pod |

### PromQL Queries

Application request counter:

    sum(app_requests_total{namespace="demo",job="devops-app"})

Application request rate:

    sum(rate(app_requests_total{namespace="demo",job="devops-app"}[5m]))

Available application scrape targets:

    sum(up{namespace="demo",job="devops-app"})

Application CPU usage:

    sum(rate(container_cpu_usage_seconds_total{namespace="demo",container="devops-app"}[5m])) by (pod)

Application memory usage:

    sum(container_memory_working_set_bytes{namespace="demo",container="devops-app"}) by (pod)

The Grafana dashboard was exported and committed to the GitOps repository for reuse.

## Rollback and Scaling

### Application Version Upgrade

The application was upgraded from version 1.0.0 to version 2.0.0 through the automated CI/CD pipeline.

| Validation | Result |
|---|---|
| Application Code Update | Successful |
| Jenkins Automated Build | Successful |
| Security Scanning | Passed |
| ECR Image Push | Successful |
| GitOps Configuration Update | Successful |
| Argo CD Synchronization | Successful |
| Application Version 2.0.0 | Verified |

### GitOps Rollback

A rollback was performed by reverting deployment configuration changes in the GitOps repository.

| Configuration | Before Rollback | After Rollback |
|---|---|---|
| Application Version | 2.0.0 | 1.0.0 |
| Container Image Tag | 5-6f1e54b | 3-a4a892b |
| Application Health | Healthy | Healthy |

Argo CD automatically synchronized the reverted configuration without rebuilding the previous container image.

Rollback commit:

    f145d4f

### Application Scaling

Application replicas were modified through GitOps.

| Operation | Replicas | Result |
|---|---|---|
| Initial Deployment | 2 | Successful |
| Scale Up | 5 | Successful |
| Scale Down | 2 | Successful |

This demonstrates declarative application scaling using Git as the source of truth.

## Testing and Validation

| Test | Result |
|---|---|
| Terraform Configuration Validation | PASS |
| Terraform Infrastructure Provisioning | PASS |
| Docker Local Application Test | PASS |
| Pytest Unit Tests | 2 Passed |
| Jenkins Pipeline Execution | PASS |
| Trivy Filesystem Security Gate | PASS |
| Trivy Container Image Security Gate | PASS |
| Negative Vulnerability Test | PASS |
| ECR Image Publication | PASS |
| EKS Worker Node Readiness | 2/2 Ready |
| Argo CD Automated Synchronization | PASS |
| Kubernetes Application Deployment | PASS |
| Application Pod Readiness | 2/2 Ready |
| Load Balancer Instance Health | 2/2 In Service |
| Application Endpoint | HTTP 200 |
| Health Endpoint | HTTP 200 |
| Metrics Endpoint | HTTP 200 |
| Application Version Upgrade | PASS |
| GitOps Rollback | PASS |
| Application Scale Up | 2 to 5 |
| Application Scale Down | 5 to 2 |
| Prometheus Application Targets | 2/2 UP |
| Grafana Application Dashboard | PASS |
| Terraform Infrastructure Cleanup | 63 Resources Destroyed |

### Jenkins Build Results

| Build | Duration | Result |
|---|---|---|
| Build #1 | 67 seconds | SUCCESS |
| Build #2 | 29 seconds | SUCCESS |
| Build #3 | 29 seconds | SUCCESS |
| Build #4 | 30 seconds | SUCCESS |
| Build #5 | 28 seconds | SUCCESS |

The durations represent observed Jenkins pipeline execution times, not complete end-to-end deployment latency.

## Project Structure

    devops-infra/
    |
    |-- docs/
    |   |-- aws-cicd-architecture.png
    |
    |-- screenshots/
    |   |-- Infrastructure evidence
    |   |-- CI/CD evidence
    |   |-- Security scanning evidence
    |   |-- Kubernetes deployment evidence
    |   |-- Monitoring evidence
    |   |-- Cleanup evidence
    |
    |-- .gitattributes
    |-- .gitignore
    |-- .terraform.lock.hcl
    |-- versions.tf
    |-- variables.tf
    |-- vpc.tf
    |-- eks.tf
    |-- ecr.tf
    |-- jenkins.tf
    |-- jenkins-userdata.sh
    |-- outputs.tf
    |-- README.md

### Terraform File Responsibilities

| File | Responsibility |
|---|---|
| versions.tf | Terraform version, provider and S3 backend |
| variables.tf | Infrastructure input variables |
| vpc.tf | VPC, subnets, routing and NAT Gateway |
| eks.tf | EKS cluster and managed node group |
| ecr.tf | ECR repository and lifecycle policy |
| jenkins.tf | Jenkins EC2, IAM, security group and Elastic IP |
| jenkins-userdata.sh | Automated Jenkins installation |
| outputs.tf | Infrastructure output values |

## Getting Started

### Prerequisites

- AWS account with appropriate permissions.
- AWS CLI v2.
- Terraform 1.10 or later.
- Git.
- Docker.
- kubectl compatible with the EKS version.
- Helm.
- GitHub repositories and Jenkins credentials.
- Existing EC2 key pair.

### 1. Clone the Infrastructure Repository

    git clone https://github.com/berlinjaish/devops-infra.git
    cd devops-infra

### 2. Configure AWS Authentication

    aws configure --profile devops
    export AWS_PROFILE=devops
    aws sts get-caller-identity

### 3. Prepare the Terraform Backend

Create a dedicated S3 bucket with versioning, encryption and public access blocking enabled.

Update the backend bucket name in versions.tf to match your own AWS account.

The original project state bucket was deleted during cleanup and must be recreated or replaced before initialization.

### 4. Configure Terraform Variables

Create a local terraform.tfvars file.

    region       = "ap-south-1"
    project      = "devops"
    k8s_version  = "1.35"
    key_name     = "your-existing-key-pair"
    my_ip_cidrs  = ["YOUR_PUBLIC_IP/32"]

Do not commit terraform.tfvars or private key files.

### 5. Provision Infrastructure

    terraform init
    terraform fmt -check
    terraform validate
    terraform plan -out=tfplan
    terraform apply tfplan

Review the Terraform plan and estimated AWS costs before applying.

### 6. Configure Kubernetes Access

    aws eks update-kubeconfig --region ap-south-1 --name devops-eks --profile devops
    kubectl get nodes

### 7. Configure Jenkins

- Retrieve the Jenkins endpoint using terraform output.
- Complete Jenkins initial setup.
- Install required Git, Pipeline and Credentials plugins.
- Configure GitHub credentials with ID github-creds.
- Create the devops-app-pipeline job.
- Configure Pipeline script from SCM.
- Set the application repository and Jenkinsfile path.
- Run the pipeline and verify security scanning.

For administrative access, prefer a secure SSH tunnel instead of transmitting credentials over public HTTP.

### 8. Install Monitoring

    helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
    helm repo update
    helm upgrade --install monitoring prometheus-community/kube-prometheus-stack --version 94.2.2 --namespace monitoring --create-namespace --wait --timeout 15m

### 9. Configure Argo CD

Install Argo CD using a compatible, version-pinned release.

Verify that Application, ApplicationSet and AppProject CRDs are available.

Update the GitOps manifests with your own ECR registry and image tag.

Apply the Argo CD application manifest from the GitOps repository.

    kubectl apply -f argocd-app.yaml
    kubectl get applications -n argocd
    kubectl get pods -n demo
    kubectl get svc -n demo

### 10. Validate the Application

    kubectl rollout status deployment/devops-app -n demo
    kubectl get pods -n demo -o wide

Retrieve the external load balancer hostname and test the application, health and metrics endpoints.

### 11. Access Monitoring Dashboards

Grafana:

    kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80

Prometheus:

    kubectl port-forward -n monitoring svc/monitoring-kube-prometheus-prometheus 9090:9090

Argo CD:

    kubectl port-forward -n argocd svc/argocd-server 8081:443

Use separate terminals for each port-forward session.

## Security Practices

| Security Control | Implementation |
|---|---|
| Private Kubernetes Workers | Enabled |
| Jenkins IP Restrictions | Enabled |
| IAM Instance Profile | Enabled |
| IMDSv2 | Required |
| Terraform State Encryption | Enabled |
| S3 Public Access Blocking | Enabled |
| Terraform State Locking | Enabled |
| ECR Immutable Tags | Enabled |
| ECR Scan on Push | Enabled |
| Trivy Vulnerability Gates | Enforced |
| Non-Root Application Container | Configured |
| Dependency Version Pinning | Implemented |
| Kubernetes Resource Limits | Configured |
| Health Probes | Configured |
| Sensitive File Exclusion | Configured |
| GitHub Credential Management | Jenkins Credentials |

These controls demonstrate practical security integration for a portfolio environment rather than a complete production security baseline.

## Project Achievements

- Provisioned 63 Terraform-managed infrastructure resources.
- Deployed an Amazon EKS cluster with two private worker nodes.
- Implemented an automated Jenkins CI pipeline.
- Successfully executed five application pipeline builds.
- Integrated filesystem and container vulnerability scanning.
- Validated security gate failure using an isolated vulnerable dependency test.
- Published versioned Docker images to Amazon ECR.
- Implemented automated GitOps deployment using Argo CD.
- Validated application upgrades and Git-based rollback.
- Demonstrated application scaling from two to five replicas and back.
- Configured Prometheus application monitoring.
- Created a reusable Grafana dashboard with five application monitoring panels.
- Collected 40 screenshots documenting implementation and validation.
- Destroyed all 63 Terraform-managed resources after testing.

## Cost and Resource Cleanup

The project was deployed as a temporary AWS learning and portfolio environment.

Major cost-generating resources included:

- Amazon EKS control plane.
- EC2 Jenkins instance.
- EKS worker nodes.
- NAT Gateway.
- Elastic Load Balancer.
- Elastic IP and public IPv4 addresses.
- EBS volumes.
- ECR image storage.
- CloudWatch logs.
- S3 state storage.

### Cleanup Procedure

1. Remove the Argo CD application.
2. Delete the Kubernetes LoadBalancer Service.
3. Verify AWS load balancer deletion.
4. Remove application and monitoring workloads.
5. Review the Terraform destroy plan.
6. Destroy Terraform-managed infrastructure.
7. Verify remaining AWS resources.
8. Remove the separately created S3 state bucket after confirming cleanup.

Terraform destroy command:

    terraform plan -destroy -out=destroy.tfplan
    terraform apply destroy.tfplan

### Cleanup Results

| Resource | Status |
|---|---|
| Terraform Resources | 63 Destroyed |
| EKS Cluster | Deleted |
| EC2 Instances | Deleted |
| ECR Repository | Deleted |
| NAT Gateway | Deleted |
| Load Balancer | Deleted |
| Elastic IP | Released |
| Project EBS Volumes | Deleted |
| Project VPC | Deleted |
| CloudWatch Log Group | Deleted |
| Terraform S3 State Bucket | Deleted |
| EKS KMS Key | Scheduled for Deletion |

AWS billing information may be delayed. Resource cleanup does not remove charges already incurred.

The project is currently not running on AWS.

## Screenshots

### Infrastructure Provisioning

| No. | Screenshot |
|---|---|
| 01 | [Terraform Project Structure](screenshots/01-terraform-project-structure.png) |
| 02 | [Terraform Validation](screenshots/02-terraform-validation.png) |
| 03 | [Terraform Deployed Resources](screenshots/03-terraform-deployed-resources.png) |
| 04 | [Terraform S3 Remote State](screenshots/04-terraform-s3-remote-state.png) |
| 05 | [S3 Versioning and Encryption](screenshots/05-s3-versioning-and-encryption.png) |
| 06 | [S3 Block Public Access](screenshots/06-s3-block-public-access.png) |

### AWS Networking

| No. | Screenshot |
|---|---|
| 07 | [VPC Overview](screenshots/07-aws-vpc-overview.png) |
| 08 | [Public and Private Subnets](screenshots/08-vpc-public-private-subnets.png) |
| 09 | [Internet Gateway](screenshots/09-vpc-internet-gateway.png) |
| 10 | [NAT Gateway](screenshots/10-vpc-nat-gateway.png) |
| 11 | [Route Tables](screenshots/11-vpc-route-tables.png) |
| 12 | [Public Route Table](screenshots/12-vpc-public-route-table.png) |
| 13 | [Private Route Table](screenshots/13-vpc-private-route-table.png) |
| 14 | [Security Groups](screenshots/14-vpc-security-groups.png) |
| 15 | [Jenkins Security Group Rules](screenshots/15-jenkins-security-group-inbound-rules.png) |

### EC2, IAM and ECR

| No. | Screenshot |
|---|---|
| 16 | [EC2 Instances Overview](screenshots/16-ec2-instances-overview.png) |
| 17 | [Jenkins EC2 Instance](screenshots/17-jenkins-ec2-instance-details.png) |
| 18 | [Jenkins IAM Role Permissions](screenshots/18-jenkins-iam-role-permissions.png) |
| 19 | [ECR Private Repository](screenshots/19-ecr-private-repository.png) |
| 20 | [ECR Docker Images](screenshots/20-ecr-docker-images.png) |
| 21 | [ECR Lifecycle Policy](screenshots/21-ecr-lifecycle-policy.png) |

### Kubernetes and Application Deployment

| No. | Screenshot |
|---|---|
| 22 | [EKS Cluster Overview](screenshots/22-eks-cluster-overview.png) |
| 23 | [EKS Worker Nodes Ready](screenshots/23-eks-worker-nodes-ready.png) |
| 24 | [Kubernetes Namespaces](screenshots/24-kubernetes-namespaces.png) |
| 25 | [Application Deployment](screenshots/25-kubernetes-application-deployment.png) |
| 26 | [Application Pods](screenshots/26-kubernetes-application-pods.png) |
| 27 | [Kubernetes LoadBalancer Service](screenshots/27-kubernetes-loadbalancer-service.png) |
| 28 | [AWS Elastic Load Balancer](screenshots/28-aws-elastic-load-balancer.png) |
| 29 | [Load Balancer Healthy Instances](screenshots/29-loadbalancer-healthy-instances.png) |
| 30 | [Live Application Browser Access](screenshots/30-live-application-browser-access.png) |

### CI/CD and DevSecOps

| No. | Screenshot |
|---|---|
| 31 | [Jenkins Pipeline Success](screenshots/31-jenkins-pipeline-success.png) |
| 32a | [Trivy Filesystem Security Scan](screenshots/32a-trivy-filesystem-security-scan.png) |
| 32b | [Trivy Docker Image Security Scan](screenshots/32b-trivy-docker-image-security-scan.png) |
| 33 | [Jenkins Automated GitOps Update](screenshots/33-jenkins-automated-gitops-update.png) |
| 38 | [Negative Security Gate Test](screenshots/38-trivy-negative-security-gate-test.jpeg) |

### GitOps and Observability

| No. | Screenshot |
|---|---|
| 34 | [Argo CD Synced and Healthy](screenshots/34-argocd-application-synced-healthy.png) |
| 35 | [Argo CD Deployment History and Rollback](screenshots/35-argocd-deployment-history-rollback.png) |
| 36 | [Prometheus Application Targets](screenshots/36-prometheus-application-targets-up.png) |
| 37 | [Grafana Application Monitoring Dashboard](screenshots/37-grafana-application-monitoring-dashboard.png) |

### Resource Cleanup

| No. | Screenshot |
|---|---|
| 39 | [Terraform Infrastructure Cleanup](screenshots/39-terraform-infrastructure-cleanup.png) |

### Key Project Demonstrations

#### Jenkins CI Pipeline

![Jenkins Pipeline](screenshots/31-jenkins-pipeline-success.png)

#### Argo CD GitOps Deployment

![Argo CD Deployment](screenshots/34-argocd-application-synced-healthy.png)

#### Grafana Application Monitoring

![Grafana Dashboard](screenshots/37-grafana-application-monitoring-dashboard.png)

#### Infrastructure Cleanup

![Terraform Cleanup](screenshots/39-terraform-infrastructure-cleanup.png)

## Known Limitations

- A single Jenkins EC2 instance is used.
- A single NAT Gateway is used to reduce lab costs.
- The EKS public API endpoint is enabled.
- Jenkins and the public application use HTTP.
- HTTPS, custom domains and AWS WAF are not implemented.
- Jenkins uses an AWS-managed ECR policy rather than a repository-scoped custom policy.
- Jenkins root EBS encryption is not explicitly configured.
- Trivy image scanning blocks fixable CRITICAL vulnerabilities, not every vulnerability.
- Horizontal Pod Autoscaling is not implemented.
- Application scaling was performed through GitOps configuration changes.
- External alert notifications are not configured.
- Exact end-to-end deployment latency and rollback downtime were not measured.
- The architecture diagram is illustrative; Terraform and Kubernetes manifests are the authoritative configuration.
- The original infrastructure has been destroyed to avoid ongoing charges.

## Future Enhancements

- HTTPS using AWS Certificate Manager and Route 53.
- AWS Load Balancer Controller and Kubernetes Ingress.
- Private EKS API access.
- Least-privilege IAM policies.
- Encrypted Jenkins EBS volumes.
- Highly available Jenkins architecture.
- External Secrets integration.
- Horizontal Pod Autoscaler and Cluster Autoscaler.
- SonarQube code quality analysis.
- Terraform CI/CD with OIDC authentication.
- Kustomize or Helm-based application deployments.
- Prometheus alert notifications.
- Canary and blue-green deployments using Argo Rollouts.
- Automated infrastructure security scanning.

## Learning Outcomes

This project provided hands-on experience in:

- AWS cloud networking and infrastructure provisioning.
- Terraform modules, remote state and infrastructure lifecycle.
- IAM roles and cloud security controls.
- Linux-based Jenkins administration.
- Automated CI/CD pipeline development.
- Docker containerization.
- DevSecOps vulnerability scanning and security gates.
- Amazon ECR container image management.
- Amazon EKS and Kubernetes administration.
- GitOps continuous deployment using Argo CD.
- Kubernetes application health checks and resource management.
- Prometheus monitoring and Grafana dashboard creation.
- Application release management, rollback and scaling.
- AWS troubleshooting and cost-conscious resource cleanup.

## Author

**Berlin Jaish**

BE Cyber Security Engineering

Cloud, DevOps and Cloud Security Enthusiast

GitHub: [berlinjaish](https://github.com/berlinjaish)

---

This project was developed as a hands-on AWS DevOps, DevSecOps and GitOps portfolio project.
