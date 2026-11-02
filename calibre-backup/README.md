# Calibre-Web backup

Private S3 bucket for restic backups of the homelab Calibre-Web library. The CronJobs live in `homelab-core-infra/calibre-web`.

| Bucket | IAM user | Library |
|---|---|---|
| `kwm-calibre-web-backup` | `calibre-web-backup` | `/mnt/seagate/calibre-web` |

## Apply

```bash
terraform init
terraform plan
terraform apply
terraform output -json access_keys
```

`access_keys` prints `calibre_web` with `id` (`AWS_ACCESS_KEY_ID`) and `secret` (`AWS_SECRET_ACCESS_KEY`). Seal those into `calibre-web/sealed-backup-secret.yaml`.

The bucket cannot be restored without `RESTIC_PASSWORD`. Bucket policy denies non-TLS requests and TLS older than 1.2. The IAM user has no `s3:DeleteObjectVersion`; a restic delete leaves the previous object version for 30 days.
