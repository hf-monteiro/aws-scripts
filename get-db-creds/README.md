# AWS Secrets Manager Script

This Python script reads database credentials for an environment from AWS Secrets Manager and prints the username. The password is masked unless you ask for it.

## Installation/Requirements

```
pip install -r requirements.txt
```

## Secret format

The script reads `dev/your-aws-secret` or `stage/your-aws-secret` (placeholders; edit them in the script). Each secret must be a JSON string with these keys:

```json
{
  "GLOBAL_DATASOURCE_USERNAME": "app_user",
  "GLOBAL_DATASOURCE_PASSWORD": "..."
}
```

## Usage

```
./get-db-creds.py [dev|stage] [--show-password]
```

- The environment defaults to `dev`.
- `--show-password` prints the password; without it the password is shown as `***`.
- If the secret cannot be read, for example because you are signed in to the wrong account, the script exits with code 1.
