variable "ami_id" {
    type = string
    default =  "ami-0317b0f0a0144b137"
}
variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "vpc_security_group_ids" {
    type = string
    default = ["sg-0c78535db3865697a"]
  
}