# Sample IaC Repository (User Monorepo)

Example Terraform that creates an S3 bucket compliant with the organization's Sentinel policies:

- **S3 bucket is not public** — `aws_s3_bucket_public_access_block` blocks all public access.
- **S3 bucket is encrypted** — `aws_s3_bucket_server_side_encryption_configuration` enables server-side encryption (SSE-S3 by default).

Use this repo (or copy from it) in your monorepo; the Production Gate will run Sentinel policies from the [sample policies repo](../policies) when promoting to production.

## Layout

```
infra/
  terraform/
    main.tf       # S3 bucket and related resources
    variables.tf
    outputs.tf
    versions.tf
```

## Requirements

- Terraform >= 1.0
- AWS provider >= 5.0
- Backend: configure for Terraform Cloud or local (see below)

## Usage

1. Configure backend (e.g. Terraform Cloud) in `backend.tf` or via `-backend-config`.
2. Set AWS region (e.g. `TF_VAR_aws_region=us-east-1`).
3. Run `terraform init`, `terraform plan`, `terraform apply` (or use TFC / GitHub Actions).

## Compliance

The S3 bucket in `main.tf` is intentionally compliant:

- **Public access:** `aws_s3_bucket_public_access_block` sets all four block options to `true`.
- **Encryption:** `aws_s3_bucket_server_side_encryption_configuration` applies SSE-S3 by default.

If you remove the public access block or encryption configuration, the Sentinel policies in the policy set will fail the run.
