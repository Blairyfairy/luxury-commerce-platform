# Deployment

Use GitHub OIDC rather than long-lived AWS keys. Configure `AWS_ROLE_ARN`, `AWS_REGION`, `S3_BUCKET`, and `CLOUDFRONT_DISTRIBUTION_ID` as repository variables or secrets, then run the Deploy workflow.
