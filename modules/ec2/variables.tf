variable "instance_type" {
  type    = string
  default = "t3.micro"
}

locals {
  ami = "ami-0a0ff88d0f3f85a14"
}

output "instance_id" {
  description = "These are the IDs of my EC2 instances"
  value       = aws_instance.this.id
}

variable "security_group" {
  type = list(string)
}

variable "subnetid" {
  type = string
}
