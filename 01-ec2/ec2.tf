resource "aws_instance" "sample" {
ami = "ami-0055977a6e828a4f4"
instance_type = "t3.micro"
 vpc_security_group_ids = [aws_security_group.sample.id]
    tags = {
    Name = "roboshop-sample"
    }
}

resource "aws_security_group" "sample" {
  name = "sample"
  description = " allow ingress and egress "
  
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
   }
    egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "roboshop-sample"
  }
}