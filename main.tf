# -----------------------------------------------------------------------------
# 1. VPC
# -----------------------------------------------------------------------------
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  # Give instances DNS hostnames (e.g. ec2-1-2-3-4.compute-1.amazonaws.com).
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "${var.project_name}-vpc"
    project = var.project_name
  }
}

# -----------------------------------------------------------------------------
# 2. Internet Gateway
# -----------------------------------------------------------------------------
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${var.project_name}-igw"
    project = var.project_name
  }
}

# -----------------------------------------------------------------------------
# 3. Subnet
# -----------------------------------------------------------------------------
resource "aws_subnet" "subnet-1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidr

  # Automatically give instances launched in this subnet a public IP address,
  # so they can be reached from the internet.
  map_public_ip_on_launch = true

  tags = {
    Name    = "${var.project_name}-public-subnet"
    project = var.project_name
  }
}

# -----------------------------------------------------------------------------
# 4. Route Table
# -----------------------------------------------------------------------------
resource "aws_route_table" "rt-1" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name    = "${var.project_name}-public-rt"
    project = var.project_name
  }
}

# -----------------------------------------------------------------------------
# 5. Route Table Association
# -----------------------------------------------------------------------------
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.subnet-1.id
  route_table_id = aws_route_table.rt-1.id
}

# -----------------------------------------------------------------------------
# 6. Security Group
# -----------------------------------------------------------------------------
resource "aws_security_group" "web" {
  name        = "${var.project_name}-web-sg"
  description = "Security group for the checkpoint EC2 instance"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name    = "${var.project_name}-web-sg"
    project = var.project_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web.id
  description       = "Allow SSH"
  cidr_ipv4         = var.allowed_ssh_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"

  tags = {
    Name    = "${var.project_name}-allow-ssh"
    project = var.project_name
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web.id
  description       = "Allow HTTP"
  cidr_ipv4         = var.allowed_http_cidr
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"

  tags = {
    Name    = "${var.project_name}-allow-http"
    project = var.project_name
  }
}

resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.web.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # "-1" means all protocols and all ports.

  tags = {
    Name    = "${var.project_name}-allow-all-outbound"
    project = var.project_name
  }
}

# -----------------------------------------------------------------------------
# 7. EC2 Instance
# -----------------------------------------------------------------------------
resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type # Small, low-cost instance type.
  key_name      = var.key_name

  subnet_id = aws_subnet.subnet-1.id

  vpc_security_group_ids = [aws_security_group.web.id]

  tags = {
    Name    = "${var.project_name}-web-server"
    project = var.project_name
  }
}
