resource "aws_key_pair" "key" {
  public_key = file(var.aws_key.public_key)
  key_name   = var.aws_key.key_name
}
data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "web" {

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.sg_tf.id]
  key_name                    = aws_key_pair.key.key_name
  subnet_id                   = aws_subnet.pub_subnets[0].id
  associate_public_ip_address = true
  tags = {
    Name = "Ubuntu"
  }

  user_data = <<-EOF
#!/bin/bash

set -e

export DEBIAN_FRONTEND=noninteractive

# Retry update
for i in 1 2 3; do
  apt-get update -y && break
  sleep 10
done

apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

# Ensure nginx is running
systemctl restart nginx

echo "Hello from Terraform AWS" > /var/www/html/index.html

EOF

}
