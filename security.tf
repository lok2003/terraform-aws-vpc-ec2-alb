
resource "aws_security_group" "sg_tf" {
  vpc_id = aws_vpc.my_vpc.id
  name   = var.sg_tf.name
  tags = {
    Name = var.sg_tf.name
  }
}
resource "aws_vpc_security_group_ingress_rule" "ingress" {
  count             = length(var.sg_tf.ingress_rules)
  from_port         = var.sg_tf.ingress_rules[count.index].from_port
  to_port           = var.sg_tf.ingress_rules[count.index].to_port
  ip_protocol       = var.sg_tf.ingress_rules[count.index].ip_protocol
  cidr_ipv4         = var.sg_tf.ingress_rules[count.index].cidr_ipv4
  security_group_id = aws_security_group.sg_tf.id
  tags = {
    Name = var.sg_tf.ingress_rules[count.index].name
  }
}

resource "aws_vpc_security_group_egress_rule" "egress" {
  ip_protocol       = "-1"
  from_port         = -1
  to_port           = -1
  cidr_ipv4         = "0.0.0.0/0"
  security_group_id = aws_security_group.sg_tf.id
  tags = {
    Name = "egress"
  }
}