output "aws_instance_public_ip" {
    value = aws_instance.webserver.public_ip
  
}
output "aws_security_group_id" {
    value = aws_security_group.web_sg.id
  
}