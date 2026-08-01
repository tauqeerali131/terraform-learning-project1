locals {
  common_tags = {
    Environment = var.environment
    managed_by  = "Terraform"
  }

  ec2_instances = {
    public-a = {
      subnet_id = aws_subnet.public_subnet_a.id
      public_ip = true
    }
    public-b = {
      subnet_id = aws_subnet.public_subnet_b.id
      public_ip = true
    }
    private-a = {
      subnet_id = aws_subnet.private_subnet_a.id
      public_ip = false
    }
    private-b = {
      subnet_id = aws_subnet.private_subnet_b.id
      public_ip = false
    }
  }
}