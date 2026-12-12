# AWS Role Creation Script

This Python script creates the same IAM role in every account of an AWS Organization. For each member account it assumes an existing admin role, creates a role that a given external AWS account can assume, and attaches a managed policy to it (`ReadOnlyAccess` by default). If the role already exists, it still attaches the policy.

## Prerequisites

- Python 3.x with Boto3 (`pip install boto3`)
- Credentials in the Organizations management account (or a delegated administrator) that can list accounts and assume a role in each member account
- An existing role in each member account that can create roles and attach policies (default name `terraform`)

## Usage

```sh
./main.py <external_account_id> <role_name> [--assume-role-name NAME] [--policy-arn ARN]
```

- `<external_account_id>`: AWS account ID allowed to assume the new role. The trust policy allows that account's root principal.
- `<role_name>`: name of the role to create in each account.
- `--assume-role-name`: existing role to assume in each member account (default `terraform`).
- `--policy-arn`: managed policy to attach (default `arn:aws:iam::aws:policy/ReadOnlyAccess`).

Accounts where the role cannot be assumed are reported on stderr and skipped.
