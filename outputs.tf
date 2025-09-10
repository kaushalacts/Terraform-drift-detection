output "instnace_id" {

    decription = "ID of the EC2 instance"
    value      = "aws_instance.demo_instance.id
}

output "security_group_id" {

    description = "ID of the Security Group"
    value       =  "aws_security_group.demo_sg.id
}