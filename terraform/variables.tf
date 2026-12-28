variable "project_name" {
  description = "Name of the deployment project"
  type        = string
  default     = "automated-deployment-project"
}

variable "instance_type" {
  description = "AWS EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Name of the EC2 instance"
  type        = string
  default     = "automated-deployment-server"
}
