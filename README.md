# Prefect + Terraform: Scalable Flow Deployment

This project demonstrates how to use **Terraform** to manage and deploy **Prefect flows and infrastructure** in a scalable, modular, and maintainable way.

---

## Problem Statement

While deploying flows using `prefect.yaml` is straightforward, the configuration file tends to grow significantly over time.  
This makes it:

- Hard to maintain  
- Difficult to scale  
- Error-prone for multi-flow setups  

---

## Solution

To address this, we leveraged **Terraform** to:

- Modularize flow and deployment configurations  
- Manage infrastructure as code  
- Enable scalable and reusable deployments  

---

## Architecture Overview

```text
Terraform Modules → Prefect API → Work Pools → Deployments → Flows
```

## Getting Started

Follow the steps below to deploy Prefect flows using Terraform.

---

### 1. Clone the Repository

```bash
git clone https://github.com/2Prachita/prefect-terraform.git
cd prefect-terraform
```

### 2. Navigate to Terraform Directory
```bash
cd terraform
```
### 2. Navigate to Terraform Directory
```bash
export PREFECT_API_URL="your_prefect_api_url"
export PREFECT_API_KEY="your_prefect_api_key"
```

### 3. (Optional: if using .env file)
```bash
set -a
source .env
set +a
```

### 4. Initialize Terraform
```bash
terraform init
```

### 5. Review execution plan
```bash
terraform plan
```

### 6. Apply changes
```bash
terraform apply
```