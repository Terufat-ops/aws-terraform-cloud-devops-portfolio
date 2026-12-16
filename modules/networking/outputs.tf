output "vpc_id" {
  value = aws_vpc.portfolio_vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "web_security_group_id" {
  value = aws_security_group.web_sg.id
}
