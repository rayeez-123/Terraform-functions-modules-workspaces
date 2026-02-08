output "vpc_name" {
  value = var.vpc_name
}

output "public_subnet_ids" {
  value = aws_subnet.public_subnets[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnets[*].id
}


output "igw_gw" {
  value = aws_internet_gateway.IGW_Terra.id
}

output "vpc_id" {
  value = aws_vpc.Vpc_Terra.id
}

output "environment" {
  value = var.environment
}

output "az_name" {
  value = var.az_name
}

