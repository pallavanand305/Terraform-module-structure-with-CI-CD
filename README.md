# Terraform VPC Module with CI/CD Integration

A production-ready Terraform module for creating AWS VPC infrastructure with integrated CI/CD pipeline and least-privilege security policies.

## Repository Structure

```
Terraform-module-structure-with-CI-CD-integration/
├── .github/
│   └── workflows/
│       └── terraform.yml          # CI/CD pipeline configuration
├── examples/
│   ├── main.tf                    # Example usage of the module
│   ├── backend.tf                 # Backend configuration example
│   └── .terraform.lock.hcl        # Provider version lock
├── cost-optimization.tf           # NAT Gateway and EIP resources
├── disaster-recovery.tf           # AWS Config, CloudTrail setup
├── example-instance.tf            # Example EC2 instance
├── iam-policies.tf               # IAM roles and policies
├── kms.tf                        # KMS keys for encryption
├── main.tf                       # Core VPC resources
├── monitoring.tf                 # VPC Flow Logs, CloudWatch
├── outputs.tf                    # Module outputs
├── scaling.tf                    # Auto-scaling and multi-AZ logic
├── security.tf                   # VPC endpoints, NACLs
├── variables.tf                  # Input variables with validation
├── versions.tf                   # Terraform and provider versions
├── .checkov.yml                  # Security scanning configuration
├── .gitignore                    # Git ignore patterns
├── .releaserc.json              # Semantic release configuration
└── README.md                     # This file
```

## Features

- **Production-Ready VPC**: Multi-AZ VPC with public/private/database subnets
- **Security First**: Least-privilege IAM policies, NACLs, and security scanning
- **CI/CD Integration**: GitHub Actions pipeline with automated testing
- **Cost Optimization**: Single NAT gateway option, VPC endpoints
- **Monitoring & Logging**: VPC Flow Logs, CloudTrail, AWS Config
- **Disaster Recovery**: Multi-region support, backup configurations
- **Validation**: Input validation and format checking
- **Documentation**: Comprehensive examples and usage guides

## Usage

```hcl
module "vpc" {
  source = "github.com/pallavanand305/Terraform-module-structure-with-CI-CD-integration"

  name_prefix            = "my-project"
  vpc_cidr              = "10.0.0.0/16"
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.10.0/24", "10.0.20.0/24"]
  enable_nat_gateway    = true

  tags = {
    Environment = "production"
    Project     = "my-project"
  }
}
```

## Module Components

### Core Infrastructure (`main.tf`)
- VPC with DNS support
- Internet Gateway
- Public and Private Subnets
- Route Tables and Associations
- Security Groups

### Scaling & High Availability (`scaling.tf`)
- Multi-AZ subnet distribution
- Auto-generated subnet CIDRs
- Database subnet groups
- Configurable AZ limits

### Security (`security.tf`)
- VPC Endpoints (S3, EC2)
- Network ACLs for additional security
- Least-privilege security groups

### Cost Optimization (`cost-optimization.tf`)
- Elastic IPs for NAT Gateways
- Single vs Multiple NAT Gateway options

### Monitoring (`monitoring.tf`)
- VPC Flow Logs
- CloudWatch Log Groups
- KMS encryption for logs

### Disaster Recovery (`disaster-recovery.tf`)
- AWS Config for compliance
- CloudTrail for audit logging
- Multi-region trail support

### IAM & Security (`iam-policies.tf`)
- GitHub Actions OIDC integration
- Least-privilege IAM policies
- Service-linked roles

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name_prefix | Name prefix for all resources | `string` | n/a | yes |
| vpc_cidr | CIDR block for VPC | `string` | `"10.0.0.0/16"` | no |
| public_subnet_cidrs | CIDR blocks for public subnets | `list(string)` | `["10.0.1.0/24", "10.0.2.0/24"]` | no |
| private_subnet_cidrs | CIDR blocks for private subnets | `list(string)` | `["10.0.10.0/24", "10.0.20.0/24"]` | no |
| enable_nat_gateway | Enable NAT Gateway for private subnets | `bool` | `true` | no |
| single_nat_gateway | Use single NAT gateway for cost optimization | `bool` | `false` | no |
| create_database_subnets | Create database subnets | `bool` | `false` | no |
| enable_vpc_endpoints | Enable VPC endpoints | `bool` | `false` | no |
| enable_flow_logs | Enable VPC Flow Logs | `bool` | `true` | no |
| enable_network_acls | Enable Network ACLs | `bool` | `false` | no |
| enable_config | Enable AWS Config | `bool` | `false` | no |
| enable_cloudtrail | Enable CloudTrail | `bool` | `false` | no |
| max_azs | Maximum number of AZs to use | `number` | `3` | no |
| log_retention_days | CloudWatch log retention in days | `number` | `365` | no |
| tags | Tags to apply to all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the VPC |
| vpc_cidr_block | CIDR block of the VPC |
| public_subnet_ids | IDs of the public subnets |
| private_subnet_ids | IDs of the private subnets |
| database_subnet_ids | IDs of the database subnets |
| internet_gateway_id | ID of the Internet Gateway |
| nat_gateway_ids | IDs of the NAT Gateways |
| web_security_group_id | ID of the web security group |
| default_security_group_id | ID of the default security group |
| database_subnet_group_name | Name of the database subnet group |
| vpc_flow_log_id | ID of the VPC Flow Log |
| availability_zones | List of availability zones used |

## CI/CD Pipeline

The module includes a comprehensive GitHub Actions pipeline (`.github/workflows/terraform.yml`) that:

### Pipeline Stages
1. **Validate**: 
   - Terraform format checking
   - Syntax validation
   - Provider initialization

2. **Security Scan**:
   - Checkov security analysis
   - Infrastructure as Code scanning
   - Security best practices validation

3. **Test**:
   - Example configuration testing
   - Module validation
   - Integration testing

4. **Plan** (PR only):
   - Infrastructure change planning
   - Cost estimation
   - Impact analysis

5. **Release** (main branch):
   - Semantic versioning
   - Automated releases
   - Change documentation

### Security Scanning Configuration
- **Checkov**: `.checkov.yml` configuration
- **Skip Rules**: Documented exceptions
- **Soft Fail**: Non-blocking for development

## Security Features

### Network Security
- **Default Security Group**: Locked down by default
- **Network ACLs**: Optional additional layer security
- **VPC Endpoints**: Secure AWS service access
- **Flow Logs**: Network traffic monitoring

### Access Control
- **IAM Policies**: Least-privilege access
- **OIDC Integration**: Secure GitHub Actions authentication
- **KMS Encryption**: Log and data encryption

### Compliance & Auditing
- **AWS Config**: Configuration compliance
- **CloudTrail**: API call auditing
- **Input Validation**: Terraform variable validation
- **Security Scanning**: Automated Checkov analysis

### Best Practices
- No hardcoded credentials
- Encrypted storage and transit
- Multi-AZ deployment
- Comprehensive tagging strategy

## Usage Examples

### Basic VPC
```hcl
module "vpc" {
  source = "github.com/pallavanand305/Terraform-module-structure-with-CI-CD-integration"

  name_prefix = "my-project"
  vpc_cidr    = "10.0.0.0/16"
  
  tags = {
    Environment = "production"
    Project     = "my-project"
  }
}
```

### Production VPC with All Features
```hcl
module "vpc" {
  source = "github.com/pallavanand305/Terraform-module-structure-with-CI-CD-integration"

  name_prefix              = "prod"
  vpc_cidr                = "10.0.0.0/16"
  public_subnet_cidrs     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs    = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
  
  # High Availability
  enable_nat_gateway      = true
  single_nat_gateway      = false
  max_azs                 = 3
  
  # Database Tier
  create_database_subnets = true
  
  # Security
  enable_vpc_endpoints    = true
  enable_network_acls     = true
  
  # Monitoring
  enable_flow_logs        = true
  enable_config          = true
  enable_cloudtrail      = true
  
  # Configuration
  config_s3_bucket       = "my-config-bucket"
  cloudtrail_s3_bucket   = "my-cloudtrail-bucket"
  log_retention_days     = 365
  
  tags = {
    Environment = "production"
    Project     = "enterprise-app"
    CostCenter  = "engineering"
  }
}
```

### Cost-Optimized VPC
```hcl
module "vpc" {
  source = "github.com/pallavanand305/Terraform-module-structure-with-CI-CD-integration"

  name_prefix         = "dev"
  vpc_cidr           = "10.0.0.0/16"
  
  # Cost optimization
  single_nat_gateway = true
  enable_flow_logs   = false
  max_azs           = 2
  
  tags = {
    Environment = "development"
    Project     = "cost-optimized"
  }
}
```

## Development

### Local Development
1. Clone the repository
2. Install Terraform >= 1.0
3. Configure AWS credentials
4. Run example:
   ```bash
   cd examples
   terraform init
   terraform plan
   ```

### Contributing
1. Fork the repository
2. Create a feature branch
3. Make changes and run `terraform fmt`
4. Add tests if needed
5. Create a pull request
6. CI/CD pipeline will validate changes

### Testing
- **Format**: `terraform fmt -check -recursive`
- **Validate**: `terraform validate`
- **Security**: `checkov -d .`
- **Example**: `cd examples && terraform plan`

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        AWS VPC                              │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────┐ │
│  │   Public AZ-A   │  │   Public AZ-B   │  │ Public AZ-C  │ │
│  │   10.0.1.0/24   │  │   10.0.2.0/24   │  │ 10.0.3.0/24  │ │
│  └─────────────────┘  └─────────────────┘  └──────────────┘ │
│           │                     │                   │        │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────┐ │
│  │  Private AZ-A   │  │  Private AZ-B   │  │ Private AZ-C │ │
│  │  10.0.10.0/24   │  │  10.0.20.0/24   │  │ 10.0.30.0/24 │ │
│  └─────────────────┘  └─────────────────┘  └──────────────┘ │
│           │                     │                   │        │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────┐ │
│  │      DB AZ-A    │  │      DB AZ-B    │  │    DB AZ-C   │ │
│  │  10.0.20.0/24   │  │  10.0.21.0/24   │  │ 10.0.22.0/24 │ │
│  └─────────────────┘  └─────────────────┘  └──────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

## Requirements

- **Terraform**: >= 1.0
- **AWS Provider**: ~> 5.0
- **AWS CLI**: Configured with appropriate permissions
- **GitHub**: For CI/CD integration (optional)

## License

MIT License