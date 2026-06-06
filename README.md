<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:7C3AED,45:2563EB,100:16A34A&height=190&section=header&text=Terraform%20VPC%20Project&fontSize=42&fontColor=ffffff&animation=fadeIn" alt="Terraform VPC Project Banner" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-VPC-7C3AED?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform" />
  <img src="https://img.shields.io/badge/AWS-Networking-FF9900?style=for-the-badge&logo=amazon-aws&logoColor=white" alt="AWS" />
  <img src="https://img.shields.io/badge/Subnets-2%20Public%20%2B%202%20Private-2563EB?style=for-the-badge" alt="Subnets" />
  <img src="https://img.shields.io/badge/No%20Count-Simple%20Resources-16A34A?style=for-the-badge" alt="No Count" />
</p>

# Project 05 (Terraform): VPC Complete Networking

Welcome to the Terraform VPC project. In this project, you will create a complete AWS network using simple Terraform files and separate `dev` / `prod` variable files.

> Goal: Learn how Terraform creates AWS networking: **VPC → subnets → route tables → IGW → NAT Gateway**.

---

## Project Snapshot

| Area | Details |
|---|---|
| Tool | Terraform |
| Cloud | AWS |
| Resources | VPC, 2 public subnets, 2 private subnets, IGW, NAT Gateway, route tables |
| Style | Simple individual resource blocks |
| No Count | Each subnet and association has its own block |
| Environments | `env/dev.tfvars` and `env/prod.tfvars` |

---

## Architecture

```mermaid
%%{init: {"theme": "base", "themeVariables": {"primaryColor": "#efe7ff", "primaryBorderColor": "#7c3aed", "lineColor": "#2563eb", "fontFamily": "Inter, Arial", "tertiaryColor": "#dcfce7"}}}%%
flowchart LR
  classDef tf fill:#efe7ff,stroke:#7c3aed,stroke-width:2px,color:#111827;
  classDef vpc fill:#fef3c7,stroke:#f59e0b,stroke-width:2px,color:#111827;
  classDef pub fill:#dbeafe,stroke:#2563eb,stroke-width:2px,color:#111827;
  classDef priv fill:#dcfce7,stroke:#16a34a,stroke-width:2px,color:#111827;
  classDef gw fill:#f1f5f9,stroke:#64748b,stroke-width:2px,color:#111827;

  Terraform["Terraform CLI"]
  Vars["dev.tfvars or prod.tfvars"]

  subgraph AWS["AWS Cloud"]
    VPC["VPC"]
    IGW["Internet Gateway"]
    NAT["NAT Gateway"]
    Pub1["Public Subnet 1"]
    Pub2["Public Subnet 2"]
    Priv1["Private Subnet 1"]
    Priv2["Private Subnet 2"]
    PubRT["Public Route Table"]
    PrivRT["Private Route Table"]
  end

  Terraform --> Vars
  Vars --> VPC
  VPC --> Pub1
  VPC --> Pub2
  VPC --> Priv1
  VPC --> Priv2
  Pub1 --> PubRT
  Pub2 --> PubRT
  PubRT --> IGW
  Priv1 --> PrivRT
  Priv2 --> PrivRT
  PrivRT --> NAT
  NAT --> IGW

  class Terraform,Vars tf
  class AWS,VPC vpc
  class Pub1,Pub2,PubRT pub
  class Priv1,Priv2,PrivRT priv
  class IGW,NAT gw
```

---

## Repository Files

| File | Purpose |
|---|---|
| `provider.tf` | AWS provider and provider version |
| `backend.tf` | S3 remote backend for Terraform state |
| `var.tf` | Input variables |
| `main.tf` | All AWS networking resources |
| `outputs.tf` | Output values after apply |
| `env/dev.tfvars` | Dev environment values |
| `env/prod.tfvars` | Prod environment values |

---

## What Terraform Creates

- 1 VPC
- 2 public subnets
- 2 private subnets
- 1 Internet Gateway
- 1 public route table
- 2 public subnet route table associations
- 1 Elastic IP
- 1 NAT Gateway
- 1 private route table
- 2 private subnet route table associations

---

## SECTION 1: Install Terraform

Check Terraform:

```bash
terraform version
```

If Terraform is not installed, install it first from the official Terraform website.

Also configure AWS credentials before running Terraform:

```bash
aws configure
```

---

## SECTION 2: Clone This Repo

```bash
git clone https://github.com/devopsmate7/VPC-project-complete-networking-using-Terraform.git
cd VPC-project-complete-networking-using-Terraform
```

---

## SECTION 3: Create/Update S3 Backend Bucket

This project uses S3 backend for Terraform state.

In `backend.tf`, update the bucket name if needed:

```hcl
terraform {
  backend "s3" {
    bucket  = "devopsmate7-terraform-state-bucket"
    key     = "vpc-complete-networking/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
```

Before running `terraform init`, make sure this S3 bucket already exists in AWS.

---

## SECTION 4: Initialize Terraform

Run this once:

```bash
terraform init
```

---

## SECTION 5: Run for Dev Environment

Validate:

```bash
terraform validate
```

Plan for dev:

```bash
terraform plan -var-file=env/dev.tfvars
```

Apply for dev:

```bash
terraform apply -var-file=env/dev.tfvars
```

---

## SECTION 6: Run for Prod Environment

Plan for prod:

```bash
terraform plan -var-file=env/prod.tfvars
```

Apply for prod:

```bash
terraform apply -var-file=env/prod.tfvars
```

---

## Dev vs Prod Difference

| Environment | File | VPC CIDR | Purpose |
|---|---|---|---|
| Dev | `env/dev.tfvars` | `10.10.0.0/16` | Learning/testing |
| Prod | `env/prod.tfvars` | `10.20.0.0/16` | Production-style setup |

Both use the same Terraform code. Only variable values change.

---

## SECTION 7: Destroy Resources

Destroy dev:

```bash
terraform destroy -var-file=env/dev.tfvars
```

Destroy prod:

```bash
terraform destroy -var-file=env/prod.tfvars
```

Important: NAT Gateway and Elastic IP may create cost, so destroy resources after practice.

