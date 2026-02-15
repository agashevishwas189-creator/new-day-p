provider "aws" {
    region = "ap-south-1"
    profile = "configs"
  
}

resource "aws_instance" "webserver" {
    ami = "ami-0317b0f0a0144b137"
    instance_type = t3.micro
    vpc_security_group_ids = [sg-0c78535db3865697a]

user_data = <<-EOF
               #!/bin/bash
               yum update -y
               yum install httpd -y 
               systemctl start httpd
               systemctl enable httpd
               cat <<HTML > /var/www/html/index.html
               ${file("${path.module}/index.html")}
              HTML
              EOF


}