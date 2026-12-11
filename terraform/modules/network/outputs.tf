output "vpc_id" {
  description = "create VPC"
  value       = aws_vpc.this.id

}
output "public_subnet_ids" {
  description = "create public subnets"
  value       = values(aws_subnet.public)[*].id
}
output "private_subnet_ids" {
  description = "create private subnets"
  value       = values(aws_subnet.private)[*].id
}
