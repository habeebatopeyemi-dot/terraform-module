variable "vpc_cidr" {
    type = string
    description = "CIDR block for the VPC"
    default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
    type = string
    description = "CIDR block for public subnet"
    default = "10.0.1.0/16"
}

variable "private_subnet_cidr" {
    type = string
    description = "CIDR block for private subnet"
    default = "10.0.2.0/16"
}

variable "availability_zone" {
    type = string
    description = "availability zone for subnets"
    default = "eu-north-1"
  
}

variable "environment" {
    type = string
    description = "deployment environment (dev)"
}