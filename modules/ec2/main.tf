resource "aws_instance" "this" {
  ami                    = local.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnetid
  vpc_security_group_ids = var.security_group

  key_name = "wordpress ec2 keypair"

  user_data = file("${path.module}/script.sh")
}
