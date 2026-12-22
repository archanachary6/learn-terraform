
variable "environment" {
  default = "dev"
}
variable "project" {
  default = "roboshop"
}

variable "ami_id" {
  type    = string
  default = "ami-0055977a6e828a4f4"
  description = "ami id of instance "
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
  description = "ec2 instance_type"
}

variable "instances" {
  type = list
  default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend" ]
}

variable "zone_id" {
  default = "Z02621991E99S0DWRPIJY"

}
variable "domain_name" {
    default = "archana6.store"
}


