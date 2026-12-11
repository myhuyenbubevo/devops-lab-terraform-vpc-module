# Example (done for you): the zones, the VPC and its internet gateway. They use the inputs
# var.cidr, var.name and var.az_count, so write variables.tf first.
data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs  = slice(data.aws_availability_zones.available.names, 0, var.az_count) # the first az_count zones
  tags = { Environment = var.name }
}

resource "aws_vpc" "this" {
  cidr_block           = var.cidr
  enable_dns_hostnames = true
  tags                 = merge(local.tags, { Name = var.name })
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags   = merge(local.tags, { Name = "${var.name}-igw" })
}


# --- Public Subnets ---
resource "aws_subnet" "public" {
  for_each                = toset(local.azs)
  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.key
  map_public_ip_on_launch = true

  # Berechnet ein /24-Subnetz basierend auf der Position der AZ (0, 1, 2)
  cidr_block = cidrsubnet(var.cidr, 24 - tonumber(split("/", var.cidr)[1]), index(local.azs, each.key))

  tags = merge(local.tags, { Name = "${var.name}-public-${each.key}" })
}

# --- Private Subnets ---
resource "aws_subnet" "private" {
  for_each          = toset(local.azs)
  vpc_id            = aws_vpc.this.id
  availability_zone = each.key

  # Startet ab Index 10 (z. B. 10.10.10.0/24), damit es keine Überschneidung mit Public gibt
  cidr_block = cidrsubnet(var.cidr, 24 - tonumber(split("/", var.cidr)[1]), index(local.azs, each.key) + 10)

  tags = merge(local.tags, { Name = "${var.name}-private-${each.key}" })
}

# --- Public Route Table & Associations ---
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = merge(local.tags, { Name = "${var.name}-public-rt" })
}

resource "aws_route_table_association" "public" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

# --- Optionales NAT Gateway (nur wenn var.enable_nat == true) ---
resource "aws_eip" "nat" {
  count  = var.enable_nat ? 1 : 0
  domain = "vpc"

  tags = merge(local.tags, { Name = "${var.name}-nat-eip" })
}

resource "aws_nat_gateway" "this" {
  count         = var.enable_nat ? 1 : 0
  allocation_id = aws_eip.nat[0].id
  # Platziert das NAT-Gateway im ersten öffentlichen Subnetz
  subnet_id = aws_subnet.public[local.azs[0]].id

  tags       = merge(local.tags, { Name = "${var.name}-nat" })
  depends_on = [aws_internet_gateway.this]
}

resource "aws_route_table" "private" {
  count  = var.enable_nat ? 1 : 0
  vpc_id = aws_vpc.this.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this[0].id
  }

  tags = merge(local.tags, { Name = "${var.name}-private-rt" })
}

resource "aws_route_table_association" "private" {
  for_each       = var.enable_nat ? aws_subnet.private : {}
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private[0].id
}

