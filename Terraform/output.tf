# output "file" {
#     value = local_file.animal.filename
# }

resource "local_file" "apple" {
  content  = local_file.animal.content
  filename = "${path.module}/apple.txt"
}

output "bucket_name" {
  value = aws_s3_bucket.demo.bucket
}