# IAM User

resource "aws_iam_user" "s3_user" {

  name = "s3-read-user"

}



# IAM Policy

resource "aws_iam_policy" "s3_read_only" {

  name   = "S3ReadOnlyCustomPolicy"

  policy = var.s3_read_policy

}



# Attach Policy to User

resource "aws_iam_user_policy_attachment" "attach_policy" {

  user       = aws_iam_user.s3_user.name

  policy_arn = aws_iam_policy.s3_read_only.arn

}


