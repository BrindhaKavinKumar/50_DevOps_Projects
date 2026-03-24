resource "aws_instance" "multenv_instance" {
    ami = var.ami
    key_name = var.key_name
    associate_public_ip_address = true
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    vpc_security_group_ids =  [var.security_group_id]
    

    tags = merge(
        var.common_tags,
        {
            Name = "${var.environment}-ec2"
        }
    )
}

