 # AWS IAM User and Policy Listing Script

This script is designed to list all IAM users in an AWS account and display all policies attached to each user. It includes policies directly attached to the user, policies attached through groups, and inline policies.

## Prerequisites

Before running this script, ensure you have the following:
- AWS CLI installed and configured
- AWS credentials for the profile you pass in (defaults to `AWS_PROFILE`, then `default`)

## How to Use

```
chmod +x iam-list.sh
./iam-list.sh [aws-profile]
```

For each user, the script lists:
- Policies attached directly to the user.
- Inline user policies.
- Each group the user belongs to, with the group's attached and inline policies.

## Output

A header per user followed by policy names in YAML.

## Troubleshooting

- If the script fails to run, verify that the AWS CLI is installed and the profile you passed is configured.
- Ensure you have the necessary permissions to list IAM users and policies.

For more detailed information on the commands used in this script, consult the [AWS CLI Documentation](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/iam/index.html).
