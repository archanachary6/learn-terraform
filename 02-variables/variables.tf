variable "ami_id" {
  type    = string
  default = "ami-0055977a6e828a4f4"
  description = "instance id"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
  description = "ec2 instance_type"
}
variable "ec2_tags" {
  type    = map
  default = { Name = "roboshop-sample"
  Environment = "dev"
  Terraform = "true"  
  Project = "Roboshop"
  Component = "sample"
  }
}
  variable "cidr" {
  type = list
  default = ["0.0.0.0/0"]
  }   
    
  variable "from_port" {
  type = "number"
  default = "0"
  }
  variable "in_port" {
  type = "number"
  default = "0"
  }


