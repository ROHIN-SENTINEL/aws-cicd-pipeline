
# SENTINEL — Automated CI/CD Pipeline on AWS

![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge&logo=amazonwebservices)
![GitHub](https://img.shields.io/badge/GitHub-Version_Control-181717?style=for-the-badge&logo=github)
![Linux](https://img.shields.io/badge/Linux-Ubuntu-E95420?style=for-the-badge&logo=ubuntu)
![Nginx](https://img.shields.io/badge/Nginx-Web_Server-009639?style=for-the-badge&logo=nginx)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Automated-0078D4?style=for-the-badge)

## Project Overview

SENTINEL is an end-to-end automated CI/CD pipeline built using AWS cloud services to automate application building, testing, deployment, infrastructure monitoring, and alerting.

The pipeline automatically detects changes pushed to GitHub, validates application code, generates deployment artifacts, and deploys the application to an Amazon EC2 instance running Nginx.

The project also implements centralized monitoring, application log analysis, and automated email notifications using Amazon CloudWatch and Amazon SNS.

## Architecture

```mermaid
flowchart TD
    A[Developer] -->|Git Push| B[GitHub Repository]
    B -->|AWS CodeConnections| C[AWS CodePipeline]
    C -->|Source Stage| D[Amazon S3]
    D -->|Source Artifact| E[AWS CodeBuild]
    E -->|Build Artifact| D
    E -->|Successful Build| F[AWS CodeDeploy]
    D -->|Deployment Artifact| G[CodeDeploy Agent]
    F -->|Deployment Instructions| G

    subgraph EC2[Amazon EC2 - Ubuntu]
        G --> H[Nginx Web Server]
        H --> I[Web Application]
        J[CloudWatch Agent]
    end

    K[Website Visitors] -->|HTTP| H
    H -->|Application Logs| J
    G -->|Agent Logs| J
    J --> L[Amazon CloudWatch]
    E -->|Build Logs| L
    EC2 -->|Infrastructure Metrics| L
    L --> M[Monitoring Dashboard]
    L --> N[CloudWatch Alarm]
    N --> O[Amazon SNS]
    O --> P[Email Notification]
```

## AWS Services and Technologies

| Service / Technology | Purpose |
|---|---|
| GitHub | Source code management and version control |
| AWS CodeConnections | GitHub integration and event-driven triggering |
| AWS CodePipeline | CI/CD workflow orchestration |
| AWS CodeBuild | Automated build and application validation |
| AWS CodeDeploy | Automated application deployment |
| Amazon EC2 | Application hosting infrastructure |
| Amazon S3 | Pipeline artifact storage |
| AWS IAM | Service authorization and access management |
| Amazon CloudWatch | Metrics, logs, dashboards, and alarms |
| Amazon SNS | Automated email notifications |
| Ubuntu 24.04 LTS | Server operating system |
| Nginx | Web server |
| Bash | Deployment and validation automation |
| HTML, CSS, JavaScript | Frontend web application |
| YAML and JSON | Service configuration |

## Key Features

- Automated pipeline execution on GitHub commits
- Continuous Integration and Continuous Deployment
- Automated application validation
- S3-based artifact management
- In-place application deployment
- IAM role-based service authorization
- Automatic rollback configuration
- Centralized infrastructure monitoring
- Custom memory and disk metrics collection
- Nginx application log collection
- CloudWatch Logs Insights analysis
- Threshold-based alarms
- Automated SNS email notifications
- Interactive web application showcase

## CI/CD Workflow

### 1. Source

A developer commits application changes to the GitHub main branch.

AWS CodeConnections detects the source change and automatically triggers AWS CodePipeline.

### 2. Build and Test

AWS CodeBuild provisions a temporary managed build environment and executes the instructions defined in buildspec.yml.

Automated validation includes:

- Application file existence checks
- Required HTML content validation
- Deployment configuration existence checks
- Bash script syntax validation
- Deployment script execution permissions

Successfully validated files are packaged into a deployment artifact.

### 3. Artifact Storage

Amazon S3 stores source and build artifacts used by the pipeline.

The deployment server uses IAM-authorized access to retrieve the required deployment artifact.

### 4. Deployment

AWS CodeDeploy coordinates application deployment to the EC2 instance.

The CodeDeploy Agent executes the instructions defined in appspec.yml, copies application files to the Nginx web directory, executes deployment scripts, and validates the application.

### 5. Application Hosting

The application is hosted on an Ubuntu EC2 instance running Nginx.

New application versions can be released through GitHub without manually modifying files on the server.

## Repository Structure

```text
aws-cicd-pipeline/
|
|-- index.html
|-- buildspec.yml
|-- appspec.yml
|-- README.md
|
+-- scripts/
    |-- restart_server.sh
    +-- validate_service.sh
```

| File | Responsibility |
|---|---|
| index.html | Frontend application |
| buildspec.yml | Build and automated test instructions |
| appspec.yml | Deployment configuration |
| restart_server.sh | Nginx service restart |
| validate_service.sh | Post-deployment application validation |

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | Asia Pacific (Sydney) |
| EC2 Instance Type | t3.micro |
| Operating System | Ubuntu 24.04 LTS |
| Web Server | Nginx |
| Deployment Type | In-place |
| Pipeline Type | V2 |
| Execution Mode | Superseded |
| Source Branch | main |
| Build Environment | AWS-managed Amazon Linux container |
| Artifact Storage | Amazon S3 |

## Monitoring and Observability

Amazon CloudWatch provides centralized visibility into the infrastructure and application.

### Infrastructure Metrics

The monitoring dashboard includes:

- CPU utilization
- Memory utilization
- CPU credit balance
- Incoming network traffic
- Outgoing network traffic
- EBS read activity
- EBS write activity
- Instance status check failures

### CloudWatch Agent

The CloudWatch Agent was installed and configured on the EC2 instance to collect operating system metrics and application logs.

Custom metrics are published under the CWAgent namespace.

### Centralized Logging

| Log Group | Purpose |
|---|---|
| /aws/codebuild/Rohin-CICD-Build | Build execution logs |
| /rohin-cicd/nginx/access | HTTP access logs |
| /rohin-cicd/nginx/error | Nginx error logs |
| /rohin-cicd/codedeploy | CodeDeploy Agent logs |

Project log groups are configured with a seven-day retention period.

### Log Analysis

CloudWatch Logs Insights was used to analyze real HTTP requests, including successful 200 responses and intentionally generated 404 responses.

Example query:

```text
fields @timestamp, @message
| sort @timestamp desc
| limit 20
```

### Automated Alerting

A CloudWatch memory utilization alarm was configured and integrated with Amazon SNS.

The notification system was successfully tested by temporarily lowering the alarm threshold below the measured memory utilization.

This triggered an ALARM state and delivered an email notification without generating unnecessary server load.

## Troubleshooting and Problem Resolution

### Issue 1: SSH Connection Timeout

Problem:

The initial SSH security group configuration used an IPv6 source while the connection was being established over IPv4.

Resolution:

Updated the security group to authorize SSH access from the correct public IPv4 address and verified TCP connectivity before establishing the SSH connection.

### Issue 2: Automatic Pipeline Trigger Failure

Problem:

Manual pipeline execution succeeded, but new GitHub commits did not automatically trigger deployment.

Troubleshooting:

- Verified GitHub commits
- Inspected CodePipeline execution history
- Tested manual pipeline execution
- Investigated GitHub App authorization and installation
- Created a replacement AWS CodeConnections integration
- Updated IAM permissions for the new connection ARN

Result:

Successfully restored automatic pipeline execution and deployed a new application version through a GitHub commit.

The individual underlying cause was not independently isolated.

### Issue 3: Empty CloudWatch Log Query Results

Problem:

The initial CloudWatch Logs Insights query returned no results.

Resolution:

Generated controlled HTTP traffic and reran the query.

Successfully verified centralized application log collection, including HTTP 200 and 404 responses.

## Testing and Validation

| Test | Result |
|---|---|
| Initial pipeline execution | Passed |
| Source code retrieval | Passed |
| Automated build validation | Passed |
| Application deployment | Passed |
| Automatic GitHub triggering | Passed |
| Application version updates | Passed |
| Custom memory metric publication | Passed |
| CloudWatch dashboard configuration | Configured |
| SNS email subscription | Confirmed |
| Live alarm notification | Passed |
| Nginx access log collection | Passed |
| HTTP error log analysis | Passed |
| Failed release protection | Previous application remained available |
| Automatic rollback | Configured; independent test pending |

## Security Considerations

- IAM roles instead of embedded AWS credentials
- Restricted SSH access using security groups
- Repository-specific GitHub access
- IMDSv2-enabled EC2 instance
- Non-public pipeline artifact storage
- HTTPS communication between supported AWS service endpoints
- Configured log retention

This is a learning and portfolio environment. Further production hardening would include HTTPS for the public website, more granular IAM policies, and additional security validation.

## Project Screenshots

Screenshots of the pipeline execution, application, monitoring dashboard, log analysis, and SNS notification testing can be added here.

## Future Improvements

- HTTPS with a custom domain
- Infrastructure as Code using Terraform
- Automated security scanning
- Container-based deployments
- Blue/green deployment
- Multi-AZ infrastructure
- Pipeline failure notifications
- Additional application health checks
- Independent automatic rollback testing
- Least-privilege IAM policy refinement

## Skills Demonstrated

- AWS Cloud Infrastructure
- DevOps Engineering
- CI/CD Automation
- Linux Administration
- Git and GitHub
- Bash Scripting
- IAM and Cloud Security
- Application Deployment
- Infrastructure Monitoring
- Centralized Logging
- Incident Alerting
- Technical Troubleshooting

## Author

Rohin H

Cloud Engineering | AWS | DevOps | Cybersecurity

GitHub: [ROHIN-SENTINEL](https://github.com/ROHIN-SENTINEL)

---

Built as a hands-on AWS Cloud and DevOps engineering portfolio project.
<img width="829" height="958" alt="Screenshot 2026-11-28 023736" src="https://github.com/user-attachments/assets/9760c5b3-19fb-40c8-a5c4-4a3bc9fcd823" />
<img width="1919" height="916" alt="Screenshot 2026-11-28 022947" src="https://github.com/user-attachments/assets/1a9a57b8-4714-4c57-8b53-fabcb5449c08" />
<img width="1899" height="691" alt="Screenshot 2026-11-28 022340" src="https://github.com/user-attachments/assets/bb18ed47-afa4-4229-8f28-78a0e7c5390e" />
<img width="740" height="462" alt="Screenshot 2026-11-28 002356" src="https://github.com/user-attachments/assets/edd55ef7-2cd2-4c0a-80f3-7c4bd2e0200b" />
<img width="1304" height="469" alt="Screenshot 2026-11-28 002024" src="https://github.com/user-attachments/assets/1a8d1a50-6a2f-41fe-9dd0-9f9ee3b39a91" />
<img width="1080" height="533" alt="Screenshot 2026-11-27 233051" src="https://github.com/user-attachments/assets/5652b668-dbab-47fe-8d6b-15ec0be86b86" />
