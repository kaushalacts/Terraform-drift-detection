# Terraform Drift Prevention – Team Best Practices

## Key Guidelines

1. **Source of Truth**
   - Terraform code should be the only way to modify infrastructure.
   - Avoid manual changes in AWS Console.

2. **Version Control**
   - Use Git for Terraform code.
   - Enforce pull requests and reviews before merging changes.

3. **CI/CD Pipelines**
   - Run `terraform plan` automatically on PRs.
   - Apply changes only through pipelines with approvals.

4. **Remote State & Locking**
   - Use S3 + DynamoDB for remote state storage and locks.
   - Prevent multiple people from applying at the same time.

5. **Access Control**
   - Restrict direct console access to production resources.
   - Use least-privilege IAM roles.

6. **Regular Drift Checks**
   - Schedule `terraform plan` periodically.
   - Integrate alerts for manual changes.

7. **Modules**
   - Use modules to enforce consistency across environments.

8. **Documentation**
   - Clearly document all workflows and responsibilities.
