# Project 1

## 1. Project overview

This Terraform project builds a small, basic network in AWS and launches one
virtual server (an EC2 instance) inside it.

By the end of the checkpoint you should be able to:

- Read and explain an existing Terraform project.
- Describe how the different `.tf` files work together.
- Explain how the AWS resources depend on each other.
- Make small, safe changes to the configuration and predict their effect
  using `terraform plan`.

> **Important:** In this checkpoint you will only run `terraform init`,
> `terraform validate` and `terraform plan`. Do **not** run `terraform apply`
> unless you're explicitly asked to.

## 2. Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) version
  **1.5.0 or newer** (check with `terraform version`).
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
  installed and configured with credentials, for
  example with `aws configure` or `aws configure sso`.
  - Terraform reads the same credentials as the AWS CLI. You can also use
    environment variables such as `AWS_PROFILE`.
  - **Never** write AWS credentials into any Terraform file.
- An AMI ID for your chosen region (see below).
- *(Optional)* An existing EC2 key pair in the same region, if you want SSH
  access to the instance.

### Setting your variable values

```bash
cp terraform.tfvars.example terraform.tfvars
```

Then edit `terraform.tfvars`. At a minimum, set `ami_id` to a valid AMI for
your region. AMI IDs are **different in every region**. One way to find the
latest Amazon Linux 2023 AMI for your region is:

```bash
aws ssm get-parameter \
  --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 \
  --query "Parameter.Value" --output text \
  --region af-south-1
```

> `terraform.tfvars` is listed in `.gitignore`, so your personal values are
> not committed to Git.

## 3. Practical challenges

Complete the challenges below **in pairs**. Be ready to explain your changes and your reasoning.

Before starting, run `terraform init`, `terraform validate` and
`terraform plan` once, and make sure you understand the output.

Run `terraform apply` to create resources and use AWS management console to explore what has been created.

### Challenge 1: Modify the security group

Currently, the security group only allows SSH traffic on port 22.

Your tasks:

1. Add an inbound rule that allows **HTTP** traffic on **port 80**.
2. Make sure the existing **SSH rule is preserved**.
3. Run `terraform validate`, then `terraform plan`.
4. Explain what Terraform intends to change. Which resources are being added,
   changed or destroyed, and why?

### Challenge 2: Make the EC2 instance configurable

Currently, the EC2 instance type is hardcoded in `main.tf`.

Your tasks:

1. Declare an `instance_type` variable.
2. Use that variable to make EC2 instance's type configurable without directly changing the codes.
3. Run `terraform validate`, then `terraform plan`.
5. Explain how the **variable declaration**, the **value assignment** and the
   **resource configuration** work together.