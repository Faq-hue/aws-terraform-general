output "instance_ip" {
  #value       = aws_instance.example.private_ip
  #description = "The private IP address of the example instance"
  value = {for service, i in aws_instance.example : service => i.private_ip}
}
