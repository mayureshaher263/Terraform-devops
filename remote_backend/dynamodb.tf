resource "aws_dynamodb_table" "remote_dynamodb" {
  name = "remote_backend_dynamodb"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "remote_backend_dynamodb"
  }
}
