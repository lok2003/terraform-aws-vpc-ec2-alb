resource "aws_ami_from_instance" "my_ami" {
  name               = "ami-from-ec2"
  source_instance_id = aws_instance.web.id
  depends_on         = [aws_instance.web]
}

# Launch New EC2 form Custom AMI
resource "aws_instance" "new_server" {
  count         = 3
  ami           = aws_ami_from_instance.my_ami.id
  instance_type = "t3.micro"
  tags = {
    Name = "Server-${count.index}"
  }
}