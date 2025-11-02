resource "aws_iam_user" "images_manager" {
  name = "${var.project_name}-images-manager"

  tags = {
    Name        = "Images Manager User"
    Bucket_Name = var.bucket_name
  }
}

resource "aws_iam_access_key" "images_manager" {
  user = aws_iam_user.images_manager.name
}

resource "aws_iam_user_policy" "images_manager" {
  name = "${var.project_name}-images-policy"
  user = aws_iam_user.images_manager.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ListBucket"
        Effect = "Allow"
        Action = [
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ]
        Resource = aws_s3_bucket.images.arn
      },
      {
        Sid    = "ManageObjects"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:DeleteObject",
          "s3:PutObjectAcl"
        ]
        Resource = "${aws_s3_bucket.images.arn}/*"
      }
    ]
  })
}