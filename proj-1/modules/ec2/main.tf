resource "aws_instance" "main" {
  ami           = "ami-02dfbd4ff395f2a1b"
  instance_type = var.instance_type
  subnet_id = var.subnet_id

  vpc_security_group_ids = [var.security_group]

  tags = {
    Name = "${var.env}-ec2"
  }


}