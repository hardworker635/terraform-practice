resource "aws_route_table" "videopublicRoute01" {
  vpc_id = aws_vpc.videoVPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.video_igw.id
  }

  tags = {
    Name = "videopublicRoute01"
  }
}

resource "aws_route_table_association" "public_subnet_association_01" {
  subnet_id      = aws_subnet.public_video_sub_01.id
  route_table_id = aws_route_table.videopublicRoute01.id
}

resource "aws_route_table_association" "public_subnet_association_02" {
  subnet_id      = aws_subnet.pub_video_sub_02.id
  route_table_id = aws_route_table.videopublicRoute01.id
}
