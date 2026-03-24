resource "aws_launch_template" "launch" {
  name          = "asg-launch-template"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.ec2sg.id]
  user_data              = filebase64("${path.module}/example.sh")

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "asg-instance"
    }
  }
}


resource "aws_autoscaling_group" "asg" {
  name                      = "auto-scaling-group"
  max_size                  = 4
  min_size                  = 2
  desired_capacity          = 2
  health_check_type         = "ELB"
  vpc_zone_identifier       = [aws_subnet.sub1.id, aws_subnet.sub2.id]
  health_check_grace_period = 300

  target_group_arns = [aws_lb_target_group.tg.arn]

  launch_template {
    id      = aws_launch_template.launch.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "asg-instance"
    propagate_at_launch = true
  }
}

