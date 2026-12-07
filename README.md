# Terraform Module Structure with CI/CD

A Terraform repository demonstrating a module-based infrastructure layout with CI/CD-related files.

## What it does

- Defines root Terraform configuration (`main.tf`, `provider.tf`, `variables.tf`, `outputs.tf`, `backend.tf`).
- Organizes reusable modules under `modules/`.
- Includes environment/variable example files (`terraform.tfvars`, `*.tfvars.example`) and supporting scripts/docs.

## Tech stack

- Terraform / HCL
- Shell/PowerShell scripts (present in repo)
- CI/CD workflow/config files (repository includes pipeline-related assets)

## Project layout

- `main.tf`, `provider.tf`, `variables.tf`, `outputs.tf`, `backend.tf` – root Terraform config
- `modules/` – Terraform modules
- `environments/` – environment-specific configs
- `scripts/` – helper scripts
- `terraform.tfvars.example`, `terraform.tfvars.secure.example` – variable examples

## Setup

### Prerequisites

- Terraform installed

### Configure

Copy an example tfvars file and fill in values for your environment:

```bash
copy terraform.tfvars.example terraform.tfvars
```

## Run

```bash
terraform init
terraform plan
terraform apply
```

## Usage example

```bash
terraform fmt -recursive
terraform validate
```
