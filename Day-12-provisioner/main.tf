resource "aws_instance" "example" {
  ami                    = "ami-0c01ecb5085b41ce9"
  instance_type          = "t3.micro"
  key_name               = "rohit"
  vpc_security_group_ids = ["sg-06e0fe19eeee38596"]

  provisioner "file" {
    source      = "hello.txt"
    destination = "/home/ubuntu/hello.txt"
  }

  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ips.txt"
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("${path.module}/rohit.pem")
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt update -y",
      "sudo apt install apache2 -y",
      "sudo systemctl start apache2",
      "sudo systemctl enable apache2"
    ]
  }
}
