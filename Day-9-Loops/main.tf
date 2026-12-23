resource "aws_instance" "ec2" {
    for_each = tomap({
        server-1 = "t3.micro"
        server-2 = "c7i-flex.large"
        server-3 = "t3.small"
    })
    ami = "ami-0d8b9c31ac1c908f3"
    instance_type = each.value
    key_name = "rohit"
   #count = 2
    tags = {
      Name = each.key
    }
}
