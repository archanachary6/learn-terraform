resource "aws_instance" "sample" {
ami = var.ami_id
instance_type = var.instance_type
 vpc_security_group_ids = [aws_security_group.sample.id]
    tags = {
    Name = var.ec2_tags
    }
}
resource "aws_security_group" "sample" {
  name = "sample"
  description = " allow ingress and egress "
  
  ingress {
    from_port        = var.from_port
    to_port          = var.in_port
    protocol         = "-1"
    cidr_blocks      = var.cidr
   }
    egress {
    from_port        = var.from_port
    to_port          = var.in_port
    protocol         = "-1"
    cidr_blocks      = var.cidr
  }

  tags = {
    Name = var.ec2_tags
  }
}