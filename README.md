# AWS Automation Scripts

[![CI](https://github.com/hf-monteiro/aws-scripts/actions/workflows/ci.yml/badge.svg)](https://github.com/hf-monteiro/aws-scripts/actions/workflows/ci.yml)

A collection of operational Python and Bash scripts for AWS: cross-account role creation, ECS deployment checks, Secrets Manager reads, IAM and EC2 inventory, S3 and security group audits, and SSL monitoring registration.

## Architecture

```mermaid
flowchart LR
    subgraph Scripts
        CR["create-role\n(Python)\nCreate a cross-account\nrole in every org account"]
        ECS_R["ecs-read-simple\n(Bash)\nWait for a RUNNING\ntask after deploy"]
        ECS_T["ecs-task\n(Bash)\nCheck service runs its\ncurrent task definition"]
        GS["gen-secret\n(Python)\nGenerate a random secret\nand copy to clipboard"]
        DBC["get-db-creds\n(Python)\nRead DB credentials\nfrom Secrets Manager"]
        IAM["iam-list\n(Bash)\nList IAM users\nand their policies"]
        SSL["track-ssl\n(Python)\nRegister a host\nwith TrackSSL"]
        EC2["ec2-inventory\n(Bash)\nList EC2 instances\nwith state and IPs"]
        S3["s3-audit\n(Python)\nAudit S3 buckets\nfor public access"]
        SG["sg-open-ports\n(Python)\nFind security groups\nopen to internet"]
    end

    subgraph AWS
        ORG_SVC["Organizations + STS"]
        IAM_SVC["IAM"]
        ECS_SVC["ECS"]
        SM_SVC["Secrets Manager"]
        EC2_SVC["EC2"]
        S3_SVC["S3"]
    end

    TRACK["TrackSSL API"]

    CR --> ORG_SVC
    CR --> IAM_SVC
    IAM --> IAM_SVC
    ECS_R --> ECS_SVC
    ECS_T --> ECS_SVC
    DBC --> SM_SVC
    SSL --> SM_SVC
    SSL --> TRACK
    EC2 --> EC2_SVC
    SG --> EC2_SVC
    S3 --> S3_SVC
```

`gen-secret` runs locally and calls no AWS service.

## Scripts

| Script | Language | Description |
|--------|----------|-------------|
| `create-role/` | Python | Assumes a role in every AWS Organizations member account and creates a role there that an external account can assume, with `ReadOnlyAccess` attached by default |
| `ecs-read-simple/` | Bash | Deployment wait loop: polls until a task from the service's task definition family is RUNNING, up to 5 tries; always exits 0 |
| `ecs-task/` | Bash | Checks that an ECS service runs its desired task count on the current task definition; exits non-zero if it does not stabilise |
| `gen-secret/` | Python | Generates a random secret of a given length with `secrets` and copies it to the clipboard |
| `get-db-creds/` | Python | Reads database credentials from Secrets Manager for `dev` or `stage`; masks the password unless `--show-password` is passed |
| `iam-list/` | Bash | Lists every IAM user with attached and inline policies, including policies from their groups |
| `track-ssl/` | Python | Registers a host for certificate monitoring with the TrackSSL API, reading the API key from Secrets Manager |
| `ec2-inventory/` | Bash | Lists EC2 instances with name, state, type, private IP, and AZ |
| `s3-audit/` | Python | Audits S3 buckets for public access block, versioning, and encryption |
| `sg-open-ports/` | Python | Finds security groups with ingress rules open to `0.0.0.0/0` or `::/0` |

## Prerequisites

- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configured
- Python 3.x with `boto3`; script folders with a `requirements.txt` list any extra dependencies (`track-ssl` uses `requirements-ssl.txt`)
- IAM permissions appropriate to each script's target service

## Getting Started

```shell
git clone https://github.com/hf-monteiro/aws-scripts.git
cd aws-scripts/<script-name>
pip install -r requirements.txt   # for Python scripts that have one
```

Each script folder contains its own `README.md` with specific usage instructions and examples.

## License

Released under the [MIT License](LICENSE).
