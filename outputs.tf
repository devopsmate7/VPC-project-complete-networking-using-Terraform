output "vpc_id" {
  description = "Created VPC ID."
  value       = aws_vpc.main.id
}

output "public_subnet_1_id" {
  description = "Public subnet 1 ID."
  value       = aws_subnet.public_subnet_1.id
}

output "public_subnet_2_id" {
  description = "Public subnet 2 ID."
  value       = aws_subnet.public_subnet_2.id
}

output "private_subnet_1_id" {
  description = "Private subnet 1 ID."
  value       = aws_subnet.private_subnet_1.id
}

output "private_subnet_2_id" {
  description = "Private subnet 2 ID."
  value       = aws_subnet.private_subnet_2.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID."
  value       = aws_internet_gateway.main.id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID."
  value       = aws_nat_gateway.main.id
}

output "public_route_table_id" {
  description = "Public route table ID."
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "Private route table ID."
  value       = aws_route_table.private.id
}

