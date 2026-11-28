resource "aws_s3_bucket" "remote_s3" {
  bucket = "remote-backend-s3-29251704"

  tags = {
    Name = "remote-backend-s3-29251704"
  }
}
