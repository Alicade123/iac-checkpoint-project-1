
variable "aws_region" {
  description = "The AWS region where all resources will be created."
  type        = string
  default     = "af-south-1"
}

variable "project_name" {
  description = "A short name used as a prefix in the Name tag of every resource."
  type        = string
  default     = "tf-checkpoint"
}

variable "vpc_cidr" {
  description = "The IPv4 CIDR block (IP address range) for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "The IPv4 CIDR block for the public subnet. It must fit inside the VPC CIDR block."
  type        = string
  default     = "10.0.1.0/24"
}

variable "ami_id" {
  description = "The ID of the Amazon Machine Image (AMI) used to launch the EC2 instance. AMI IDs are different in every region."
  type        = string
}

variable "key_name" {
  description = "Optional: the name of an existing EC2 key pair, needed if you want to connect to the instance over SSH."
  type        = string
  default     = null # null means "not set" - the instance is created without a key pair.
}

variable "allowed_ssh_cidr" {
  description = "The IPv4 CIDR block that is allowed to connect over SSH (port 22). Restrict this to your own IP, e.g. 203.0.113.10/32."
  type        = string
  default     = "0.0.0.0/0"
}

variable "allowed_http_cidr" {
  description = "The IPv4 CIDR block that is allowed to connect over HTTP (port 80). Restrict this to your own IP, e.g. 203.0.113.10/32."
  type        = string
  default     = "0.0.0.0/0"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
  default     = "t3.micro"
}
