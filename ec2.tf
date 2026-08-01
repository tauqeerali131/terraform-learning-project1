data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "ec2_key" {
  key_name   = "terraform-vpc-key"
  public_key = tls_private_key.ec2_key.public_key_openssh
}

resource "local_file" "ec2_private_key" {
  content         = tls_private_key.ec2_key.private_key_pem
  filename        = "${path.module}/terraform-vpc-key.pem"
  file_permission = "0600"
}

resource "aws_security_group" "allow_ssh" {
  name        = "terraform-vpc-allow-ssh"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-vpc-allow-ssh"
  }
}

resource "aws_instance" "main" {

  for_each = local.ec2_instances

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = each.value.subnet_id

  associate_public_ip_address = each.value.public_ip

  key_name = aws_key_pair.ec2_key.key_name

  vpc_security_group_ids = [
    aws_security_group.allow_ssh.id
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${var.environment}-${each.key}-instance"
    }
  )
}