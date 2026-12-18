# Project 2 — Automated Application Deployment on AWS

## Overview

An end-to-end DevOps project demonstrating automated infrastructure provisioning, configuration management, containerized application deployment, security hardening, and centralized monitoring on AWS.

## Architecture Diagram

[View AWS Architecture Diagram](architecture.md)

## Technology Stack

- AWS EC2, IAM, S3, CloudWatch and SNS
- Terraform
- Ansible
- Docker
- Python Flask and Gunicorn
- Ubuntu 24.04
- Git and GitHub

## Infrastructure as Code

- Automated EC2 provisioning
- Dedicated security groups
- Encrypted S3 remote state
- Terraform state locking
- Independent Project 2 state
- Pinned AMI for predictable infrastructure updates

## Configuration Management

- Reusable Ansible roles
- Automated Docker installation
- Automated application deployment
- CloudWatch Agent configuration
- Handler-based service restarts
- Idempotent configuration management

## Container Security and Reliability

- Non-root container execution
- Gunicorn application server
- Docker health checks
- Automatic container restart policy
- Docker log rotation

## AWS Security

- IAM instance roles
- Scoped infrastructure management permissions
- Restricted SSH and application access
- IMDSv2 enforcement
- Encrypted Terraform state

## Monitoring and Alerting

- Centralized CloudWatch application logs
- Memory and disk utilization metrics
- Memory utilization alarm above 80%
- Disk utilization alarm above 85%
- SNS notification integration
- Seven-day log retention

## Deployment

Prerequisites include AWS permissions, existing network
resources, S3 backend access, SSH keys, Terraform,
Ansible and the community.docker collection.

Configure infrastructure values and inventory for
your environment before deployment.

### Provision Infrastructure

    cd terraform
    terraform init
    terraform validate
    terraform plan
    terraform apply

### Deploy Application

    cd ../ansible
    ansible-playbook -i inventory.ini site.yml

### Verify Application Health

    ansible app-server -i inventory.ini -b \
      -m ansible.builtin.uri \
      -a "url=http://localhost:5000/health"

## Validation Results

| Test | Result |
|---|---|
| Terraform validation | Passed |
| Remote state migration | Passed |
| Infrastructure consistency | No changes |
| Ansible idempotency | 11 tasks, 0 changes |
| Application health | HTTP 200 |
| CloudWatch Agent | Running and configured |
| CloudWatch logs and metrics | Verified |
| IMDSv2 security | Verified |

## Engineering Challenges Resolved

- Prevented unintended EC2 replacement by pinning the AMI.
- Migrated Terraform state to S3 without recreating resources.
- Resolved unnecessary CloudWatch Agent restarts.
- Achieved repeatable Ansible deployments with zero changes.

## Current Scope

Production-oriented portfolio demonstration using a single
application instance. High availability, CI/CD and Kubernetes
orchestration are outside the current project scope.

## Author

Terufat Honelign
Cloud and DevOps Engineering Portfolio
