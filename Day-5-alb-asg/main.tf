## DEFAULT VPC ##
data "aws_vpc" "default" {
    default = true 
}

## CREATE A SECURITY GROUP ##
resource "aws_security_group" "sg" {
    name = "my_sg"
    description = "my_sg"
    vpc_id = data.aws_vpc.default.id 

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    tags = {
      Name = "my_sg"
    }
}

## CREATE A TARGET GROUP ## 
resource "aws_lb_target_group" "tg" {
    name = "tg"
    port = 80
    protocol = "HTTP"
    vpc_id = data.aws_vpc.default.id 
    health_check {
      path = "/"
    }
}

resource "aws_lb" "alb" {
    name = "alb"
    load_balancer_type = "application"
    internal = false 
    security_groups = [aws_security_group.sg.id]
    subnets = [
        "subnet-0435d70986ef79add",
        "subnet-00b4067ca0a95de9b"
    ]
    tags = {
      Name = "alb"
    }
}

## CREATE A LISTENER ##
resource "aws_lb_listener" "lb_listener" {
    port = 80
    protocol = "HTTP"
    load_balancer_arn = aws_lb.alb.arn 
    default_action  {
      type = "forward"
      target_group_arn = aws_lb_target_group.tg.arn
    }
}

resource "aws_launch_template" "lt" {
    name_prefix = "webtemplate"
    image_id = "ami-0d8b9c31ac1c908f3"
    key_name = "rohit"
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.sg.id]
    user_data = filebase64("/root/b36-terraform/Day-5-alb-asg/user_data.sh")
}

resource "aws_autoscaling_group" "asg" {
    name = "asg"
    desired_capacity = 2 
    min_size = 1
    max_size = 5 
    target_group_arns = [aws_lb_target_group.tg.arns]
    health_check_type = "ELB"
    vpc_zone_identifier = [
        "subnet-0435d70986ef79add",
        "subnet-00b4067ca0a95de9b"
    ]

    launch_template {
      id = aws_launch_template.lt.id 
      version = "$Latest"
    }
}

