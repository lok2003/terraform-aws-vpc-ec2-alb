output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "public_subnets" {
  value = aws_subnet.pub_subnets[*].id
}

output "private_subnets" {
  value = aws_subnet.private_subnet[*].id
}

output "instance_public_ip" {
  value = aws_instance.web.public_ip
}

output "ssh_command" {
  value = format("ssh %s@%s", var.web_server.username, aws_instance.web.public_ip)
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}
output "ami" {
  value = aws_ami_from_instance.my_ami
}