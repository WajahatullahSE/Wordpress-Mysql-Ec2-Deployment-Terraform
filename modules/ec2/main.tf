# Fetch latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = [var.ami_owner]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Public EC2 - WordPress Server
resource "aws_instance" "wordpress" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_public_id
  key_name                    = var.key_name
  vpc_security_group_ids      = [var.public_sg_id]
  associate_public_ip_address = true

  user_data = templatefile("${path.module}/userdata-wordpress.sh", {
    db_host     = aws_instance.mysql.private_ip
    db_name     = "wordpress"
    db_user     = "wpuser"
    db_password = "wpsecurepass"
  })

  tags = {
    Name        = "${var.env_tag}-wordpress-ec2"
    Environment = var.env_tag
  }

  depends_on = [aws_instance.mysql]
}

# Private EC2 - MySQL Server
resource "aws_instance" "mysql" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_private_id
  key_name               = var.key_name
  vpc_security_group_ids = [var.private_sg_id]
  associate_public_ip_address = false

  user_data = file("${path.module}/userdata-mysql.sh")

  tags = {
    Name        = "${var.env_tag}-mysql-ec2"
    Environment = var.env_tag
  }
}
