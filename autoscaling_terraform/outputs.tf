output "vpc_id" {
  value = aws_vpc.asgvpc.id
}

output "subnet_1_id" {
  value = aws_subnet.sub1.id
}

output "subnet_2_id" {
  value = aws_subnet.sub2.id
}

output "alb_dns_name" {
  value = aws_lb.test.dns_name
}

output "target_group_arn" {
  value = aws_lb_target_group.tg.arn
}

output "autoscaling_group_name" {
  value = aws_autoscaling_group.asg.name
}

output "launch_template_id" {
  value = aws_launch_template.launch.id
}

output "security_group_alb_id" {
  value = aws_security_group.albsg.id
}

output "security_group_ec2_id" {
  value = aws_security_group.ec2sg.id
}
