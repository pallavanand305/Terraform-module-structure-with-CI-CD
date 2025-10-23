# Auto-scaling subnet configuration
locals {
  max_azs = min(length(data.aws_availability_zones.available.names), var.max_azs)

  # Auto-generate subnet CIDRs if not provided
  public_subnets = length(var.public_subnet_cidrs) > 0 ? var.public_subnet_cidrs : [
    for i in range(local.max_azs) : cidrsubnet(var.vpc_cidr, 8, i + 1)
  ]

  private_subnets = length(var.private_subnet_cidrs) > 0 ? var.private_subnet_cidrs : [
    for i in range(local.max_azs) : cidrsubnet(var.vpc_cidr, 8, i + 10)
  ]

  # Common tags for all resources
  common_tags = merge(var.tags, {
    Module      = "terraform-vpc"
    ManagedBy   = "terraform"
    CreatedDate = formatdate("YYYY-MM-DD", timestamp())
    CostCenter  = lookup(var.tags, "CostCenter", "unassigned")
    Environment = lookup(var.tags, "Environment", "unknown")
    Project     = lookup(var.tags, "Project", "unassigned")
  })
}

# Database subnets for multi-tier architecture
resource "aws_subnet" "database" {
  count             = var.create_database_subnets ? local.max_azs : 0
  vpc_id            = aws_vpc.main.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, count.index + 20)
  availability_zone = data.aws_availability_zones.available.names[count.index % local.max_azs]

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-db-${count.index + 1}"
    Type = "Database"
    Tier = "Data"
  })
}

# Database subnet group
resource "aws_db_subnet_group" "main" {
  count      = var.create_database_subnets ? 1 : 0
  name       = "${var.name_prefix}-db-subnet-group"
  subnet_ids = aws_subnet.database[*].id

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-db-subnet-group"
  })
}

# Route table for database subnets
resource "aws_route_table" "database" {
  count  = var.create_database_subnets ? 1 : 0
  vpc_id = aws_vpc.main.id

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-db-rt"
  })
}

resource "aws_route_table_association" "database" {
  count          = var.create_database_subnets ? local.max_azs : 0
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database[0].id
}