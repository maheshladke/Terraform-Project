# Terraform AWS Web Server Project

This Terraform configuration provisions a simple AWS web server environment in a public subnet.

## Resources created

The code creates the following AWS resources:

- VPC
- Internet Gateway
- Public subnet
- Route table and route table association
- Security group allowing inbound HTTP and SSH traffic
- IAM role and instance profile for SSM access
- EC2 instance running Amazon Linux 2 with Apache HTTP Server installed via user data

## Prerequisites

Before running this code, make sure you have:

- Terraform installed (version 1.5 or newer)
- An AWS account
- AWS CLI configured with valid credentials
- Permission to create EC2, VPC, IAM, and networking resources in your AWS account

## Folder structure

- provider.tf: Terraform provider and AWS region configuration
- vpc.tf: VPC and internet gateway
- subnet.tf: Public subnet, route table, and association
- security-group.tf: Security group rules
- iam.tf: IAM role and instance profile
- ec2.tf: EC2 instance and user data
- variables.tf: Input variables
- terraform.tfvars: Values used by the configuration
- outputs.tf: Terraform outputs

## How to use

1. Change to the project directory:
   ```bash
   cd "project 1"
   ```

2. Initialize Terraform:
   ```bash
   terraform init
   ```

3. Review the planned changes:
   ```bash
   terraform plan
   ```

4. Apply the configuration:
   ```bash
   terraform apply
   ```

5. After deployment, view the outputs:
   ```bash
   terraform output
   ```

## Notes

- The EC2 instance is launched in a public subnet and is configured to serve a simple web page.
- The instance will be reachable over HTTP on port 80.
- SSH access depends on a valid EC2 key pair name. If you want SSH access, set `key_name` in `terraform.tfvars` to your key pair name.
- No confidential credentials or secrets are included in this project.

## Push this project to GitHub

If you want to upload the local project to GitHub, use the following commands from the project folder:

```bash
cd "project 1"
git init
git config user.name "user name "
git config user.email "YOUR_GITHUB_EMAIL"
git status
git add .
git status
git commit -m "Initial Terraform EC2 web server project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/terraform-ec2-webserver.git
git remote -v
git push -u origin main
```

Replace `YOUR_GITHUB_EMAIL` and `YOUR_USERNAME` with your actual GitHub details.

## Cleanup

To remove all created resources:

```bash
terraform destroy
```
