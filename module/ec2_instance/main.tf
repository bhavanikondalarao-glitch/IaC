# import AMI 
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # my account
}


resource "tls_private_key" "my_generated_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
# Create AWS key pair using the generated public key
resource "aws_key_pair" "my_key" {
  key_name   = "my-terraform-key"
  public_key = tls_private_key.my_generated_key.public_key_openssh
}

resource "local_file" "private_key_pem" {
  content         = tls_private_key.my_generated_key.private_key_pem
  filename        = "${path.module}/my-terraform.pem"
  file_permission = "0400"  # Secure permissions
}

resource "aws_instance" "ec2_instance_1" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name                = aws_key_pair.my_key.key_name
  subnet_id = var.subnet_id_1
  vpc_security_group_ids = var.security_id_ec2
  associate_public_ip_address = true
  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
    
    # Get public IP and write to index.html
    PUBLIC_IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
    echo "<h1>My Public IP is: $PUBLIC_IP</h1>" > /var/www/html/index.html
    EOF


  tags = {
    Name = "HelloWorld"
  }
}



resource "aws_instance" "ec2_instance_2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name                = aws_key_pair.my_key.key_name
  subnet_id = var.subnet_id_2
  vpc_security_group_ids = var.security_id_ec2
  associate_public_ip_address = true
  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
    
    # Get public IP and write to index.html
    PUBLIC_IP=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
    echo "<h1>My Public IP is: $PUBLIC_IP</h1>" > /var/www/html/index.html
    EOF


  tags = {
    Name = "HelloWorld"
  }
}