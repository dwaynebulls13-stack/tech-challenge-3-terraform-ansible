

# Allow the EC2 service to assume this IAM role.
data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    principals {
      type = "Service"

      identifiers = [
        "ec2.amazonaws.com"
      ]
    }
  }
}

# Create the IAM role for the EC2 instance.
resource "aws_iam_role" "ec2_s3_role" {
  name_prefix        = "${var.project_name}-ec2-s3-"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = {
    Name        = "${var.project_name}-ec2-s3-role"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Define permissions for only our project S3 bucket.
data "aws_iam_policy_document" "ec2_s3_access" {
  statement {
    sid    = "ListProjectBucket"
    effect = "Allow"

    actions = [
      "s3:ListBucket"
    ]

    resources = [
      aws_s3_bucket.project_bucket.arn
    ]
  }

  statement {
    sid    = "ReadWriteProjectObjects"
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]

    resources = [
      "${aws_s3_bucket.project_bucket.arn}/*"
    ]
  }
}

# Create the IAM policy.
resource "aws_iam_policy" "ec2_s3_access" {
  name_prefix = "${var.project_name}-s3-access-"
  description = "Allow EC2 access to the Tech Challenge 3 S3 bucket"
  policy      = data.aws_iam_policy_document.ec2_s3_access.json

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

# Attach the policy to the IAM role.
resource "aws_iam_role_policy_attachment" "ec2_s3_access" {
  role       = aws_iam_role.ec2_s3_role.name
  policy_arn = aws_iam_policy.ec2_s3_access.arn
}

# Create the instance profile that EC2 will use.
resource "aws_iam_instance_profile" "web_server" {
  name_prefix = "${var.project_name}-profile-"
  role        = aws_iam_role.ec2_s3_role.name

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}
