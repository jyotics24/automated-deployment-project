
# Register our public SSH key with AWS
resource "aws_key_pair" "deployment_key" {
  key_name   = "automated-deployment-key"
  public_key = file(pathexpand("~/.ssh/automated-deployment-key-new.pub"))

  tags = {
    Name    = "automated-deployment-key"
    Project = var.project_name
  }
}
