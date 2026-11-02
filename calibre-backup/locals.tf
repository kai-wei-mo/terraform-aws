locals {
  aws_region = "us-east-1"

  buckets = {
    calibre_web = {
      bucket   = "kwm-calibre-web-backup"
      iam_user = "calibre-web-backup"
      instance = "calibre-web"
    }
  }
}
