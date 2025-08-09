resource "aws_internet_gateway" "video_igw" {
  vpc_id = aws_vpc.videoVPC.id

  tags = {
    Name = "video-igw"
  }
}