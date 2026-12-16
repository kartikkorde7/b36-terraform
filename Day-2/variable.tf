variable "ami" {
    default = "ami-0d8b9c31ac1c908f3"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "key_name" {
    default = "rohit"
}

variable "sg" {
    default = "sg-06e0fe19eeee38596"
}

variable "volume_size" {
    default = 10
}

variable "volume_type" {
    default = "gp3"
}