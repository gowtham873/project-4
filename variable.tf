variable "s3_read_policy" {

  description = "S3 Read Only Policy"

  type        = string

  default     = <<EOF

{

  "Version": "2012-10-17",

  "Statement": [

    {

      "Effect": "Allow",

      "Action": [

        "s3:GetObject",

        "s3:ListBucket"

      ],

      "Resource": "*"

    }

  ]

}

EOF

}


