resource "aws_instance" "videoInst" {
  ami             = "ami-0f346136f3b372267"
  instance_type   = "t2.micro"
  key_name        = "video-key"
  subnet_id       = aws_subnet.pub_video_sub_02.id
  associate_public_ip_address = true

  vpc_security_group_ids = [aws_security_group.videoSG.id]

  tags = {
    Name = "videoInst"
  }
}