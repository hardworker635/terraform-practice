# creation of VPC 
resource "aws_vpc" "videoVPC" {
  cidr_block       = "192.168.0.0/16"
  enable_dns_support = true
  enable_dns_hostnames = true
  instance_tenancy = "default"

  tags = {
    Name = "videoVPC"
  }
}


resource "aws_subnet" "priv_video_sub_01" {
  
  vpc_id            = aws_vpc.videoVPC.id
  cidr_block        = "192.168.1.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "priv_video_sub_01"
  }
}

resource "aws_subnet" "public_video_sub_01" {
  vpc_id            = aws_vpc.videoVPC.id
  cidr_block        = "192.168.2.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "public_video_sub_01"
  }
}

resource "aws_subnet" "priv_video_sub_02" {
  vpc_id            = aws_vpc.videoVPC.id
  cidr_block        = "192.168.3.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "priv_video_sub_02"
  }
}

resource "aws_subnet" "pub_video_sub_02" {
  vpc_id            = aws_vpc.videoVPC.id
  cidr_block        = "192.168.4.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "pub_video_sub_02"
  }
}

