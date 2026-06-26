# Terraform AWS Modules

[![Terraform](https://img.shields.io/badge/Terraform-1.7+-623CE4?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Modules-FF9900?logo=amazon-aws)](https://aws.amazon.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A library of production-ready, opinionated Terraform modules for AWS. Each module follows AWS Well-Architected Framework best practices with security hardening, cost optimization, and operational excellence built in.

## Available Modules

| Module | Description | Version |
|--------|-------------|---------|
| [vpc](modules/vpc/) | Three-tier VPC with flow logs, NAT, endpoints | 1.0.0 |
| [eks](modules/eks/) | Managed Kubernetes with IRSA, Karpenter, Bottlerocket | 1.0.0 |
| [rds](modules/rds/) | Aurora PostgreSQL with Multi-AZ, encryption, backups | 1.0.0 |
| [s3](modules/s3/) | Hardened S3 bucket with versioning, encryption, lifecycle | 1.0.0 |
| [iam](modules/iam/) | IAM roles with permission boundaries and ABAC | 1.0.0 |
| [kms](modules/kms/) | KMS key with rotation, key policies, aliases | 1.0.0 |
| [cloudfront](modules/cloudfront/) | CDN distribution with WAF, logging, custom headers | 1.0.0 |
| [lambda](modules/lambda/) | Lambda with IRSA, VPC, X-Ray, reserved concurrency | 1.0.0 |
| [api-gateway](modules/api-gateway/) | REST/HTTP API with auth, throttling, WAF | 1.0.0 |
| [ecs](modules/ecs/) | ECS Fargate cluster with service discovery | 1.0.0 |
| [elasticache](modules/elasticache/) | Redis cluster with encryption in-transit and at-rest | 1.0.0 |

## Usage

```hcl
module "vpc" {
  source  = "github.com/Chebis26/terraform-aws-modules//modules/vpc"

  name               = "my-vpc"
  cidr_block         = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

  tags = {
    Environment = "production"
    ManagedBy   = "Terraform"
  }
}

module "rds" {
  source = "github.com/Chebis26/terraform-aws-modules//modules/rds"

  name           = "my-database"
  engine         = "aurora-postgresql"
  instance_class = "db.r6g.large"
  database_name  = "appdb"
  subnet_ids     = module.vpc.data_subnet_ids
  vpc_id         = module.vpc.vpc_id
}
```

## Module Design Principles

- **Secure by default** — Encryption, public access blocked, least-privilege assumed
- **No breaking changes** — Semantic versioning; major bumps for breaking changes
- **Validated inputs** — Variable validation blocks catch misconfiguration early
- **Complete outputs** — Every resource ID, ARN, and endpoint is output
- **Example included** — Every module has a working `examples/` configuration

## License

MIT License
