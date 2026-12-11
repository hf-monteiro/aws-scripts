## ECS Task Status Checker Script

This script is designed to interact with AWS Elastic Container Service (ECS) to monitor and verify the status of specific tasks within a designated ECS cluster. It aims to ensure that tasks are running as expected and facilitates a retry mechanism to handle scenarios where tasks may not be immediately available or in the desired state.

### Prerequisites

Before running this script, ensure you have:

- AWS CLI installed and configured with permission to describe ECS services and tasks.
- Bash environment to execute the script.

### Usage

```bash
chmod +x check_ecs_task.sh
./check_ecs_task.sh <cluster> <service>
```

Optional environment variables:

- `AWS_REGION`: region of the cluster (default `us-east-1`).
- `RETRIES`: number of checks before giving up (default `6`).
- `DELAY`: seconds between checks (default `30`).

The script:

- Reads the service's desired count and current task definition.
- Counts tasks that are `RUNNING` on that task definition, so tasks still on the previous revision don't count.
- Retries until enough tasks are running or the retries run out.

### Output

Each attempt prints the desired, running and up-to-date task counts. The script ends with `STABLE` and exit code `0`, or `UNSTABLE` and exit code `1`, so it can gate a CI deployment step.

### Important Notes

- The script assumes the AWS CLI is configured with sufficient permissions.
- It's designed for debugging and operational insights, not for production-grade monitoring.

For any issues or improvements, please feel free to contribute to the script or contact the maintainers.
