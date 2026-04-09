# Get latest Ubuntu 220.04 AMI

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_key_pair" "deployer" {
  key_name   = "${var.project_name}-key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBQHryUHdkeroh7n9rBz+WuCRyM+GdbgevSFiUCwGbAO venkatraghava2211@gmail.com"
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web.id]
  key_name               = aws_key_pair.deployer.key_name
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name

  user_data = <<-EOF
                #!/bin/bash
                apt update -y
                apt install -y docker.io nginx
                systemctl start docker nginx
                systemctl enable docker nginx
                echo "Hello from Terraform-provisioned EC2 instance!" > /var/www/html/index.html
                EOF

  tags = {
    Name = "${var.project_name}-web-server"
  }
}         