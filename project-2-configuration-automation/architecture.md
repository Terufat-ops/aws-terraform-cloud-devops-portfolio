# Project 2 — Architecture Diagram

```mermaid
flowchart TD
    GIT["GitHub Portfolio Repository"]

    subgraph AWS["AWS Cloud - us-east-2"]
        subgraph VPC["AWS VPC"]
            CTRL["EC2 Control Server<br/>Terraform + Ansible"]
            subgraph TARGET["EC2 Application Server"]
                SEC["IAM Role + IMDSv2<br/>Security Group"]
                APP["Docker Container<br/>Flask + Gunicorn<br/>Port 5000"]
                AGENT["CloudWatch Agent"]
                APP -->|Application Logs| AGENT
            end
            CTRL -->|Ansible SSH Port 22| TARGET
            CTRL -->|HTTP Health Check| APP
        end

        S3["Amazon S3<br/>Encrypted Remote State<br/>State Locking"]
        CW["Amazon CloudWatch<br/>Logs and Metrics"]
        ALARM["CloudWatch Alarms<br/>Memory 80% - Disk 85%"]
        SNS["Amazon SNS"]
    end

    GIT -->|Source Code| CTRL
    CTRL -->|Terraform State| S3
    AGENT -->|Logs and Metrics| CW
    CW --> ALARM
    ALARM --> SNS
    SNS --> EMAIL["Email Notifications"]

    style CTRL fill:#7c3aed,color:#fff
    style APP fill:#0284c7,color:#fff
    style S3 fill:#15803d,color:#fff
    style CW fill:#be185d,color:#fff
    style ALARM fill:#be185d,color:#fff
    style SNS fill:#be185d,color:#fff
    style SEC fill:#475569,color:#fff
```

## Architecture Highlights

- Terraform provisions AWS infrastructure.
- Ansible automates configuration and deployment.
- Docker runs the application as a non-root user.
- Security groups restrict inbound application and SSH access.
- Amazon S3 stores encrypted Terraform state with locking.
- CloudWatch collects application logs and system metrics.
- CloudWatch alarms integrate with SNS notifications.
