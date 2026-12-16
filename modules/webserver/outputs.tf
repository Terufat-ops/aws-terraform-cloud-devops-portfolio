output "web_server_public_ip" {
  value = aws_instance.web.public_ip
}
output "web_server_id" {
  value = aws_instance.web.id
}
