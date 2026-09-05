resource "aws_s3_bucket" "private_buclket" {
    bucket = "my-public-demo"
  
}

resource "aws_s3_bucket_acl" "name" {
    bucket = aws_s3_bucket.private_buclket.id
    acl = "public_acl"

}
resource "aws_s3_bucket" "secure_bucket" {
  bucket = "my-public-demlo"
}


resource "aws_s3_bucket_public_access_block" "name" {
    bucket                  = aws_s3_bucket.public_bucket.id
    block_public_acls       = True
    block_public_policy     = True
    ignore_public_acls      = True
    restrict_public_buckets = 
  
}