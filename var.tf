variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "vpc_name" {
  description = "Name tag for the VPC."
  type        = string
}

variable "internet_gateway_name" {
  description = "Name tag for the Internet Gateway."
  type        = string
}

variable "public_subnet_1_name" {
  description = "Name tag for public subnet 1."
  type        = string
}

variable "public_subnet_2_name" {
  description = "Name tag for public subnet 2."
  type        = string
}

variable "private_subnet_1_name" {
  description = "Name tag for private subnet 1."
  type        = string
}

variable "private_subnet_2_name" {
  description = "Name tag for private subnet 2."
  type        = string
}

variable "public_route_table_name" {
  description = "Name tag for the public route table."
  type        = string
}

variable "nat_eip_name" {
  description = "Name tag for the NAT Elastic IP."
  type        = string
}

variable "nat_gateway_name" {
  description = "Name tag for the NAT Gateway."
  type        = string
}

variable "private_route_table_name" {
  description = "Name tag for the private route table."
  type        = string
}

variable "az_1" {
  description = "First availability zone."
  type        = string
}

variable "az_2" {
  description = "Second availability zone."
  type        = string
}

variable "public_subnet_1_cidr" {
  description = "CIDR block for public subnet 1."
  type        = string
}

variable "public_subnet_2_cidr" {
  description = "CIDR block for public subnet 2."
  type        = string
}

variable "private_subnet_1_cidr" {
  description = "CIDR block for private subnet 1."
  type        = string
}

variable "private_subnet_2_cidr" {
  description = "CIDR block for private subnet 2."
  type        = string
}

