
# Find the default VPC in the AWS sandbox
data "aws_vpc" "default" {
  default = true
}

# Create a security group for our application
resource "aws_security_group" "deployment_sg" {
  name        = "automated-deployment-sg"
  description = "Allow SSH from home and HTTP for the application"
  vpc_id      = data.aws_vpc.default.id

  # SSH access only from home Wi-Fi public IP
  ingress {
    description = "SSH from home network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["223.185.130.183/32"]
  }

  # Public website access
  ingress {
    description = "HTTP website access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow outbound connections
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "automated-deployment-sg"
    Project = "automated-deployment-project"
  }
}
