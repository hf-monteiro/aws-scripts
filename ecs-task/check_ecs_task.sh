#!/usr/bin/env bash
# Checks that an ECS service is running tasks on its current task definition.
# Usage: ./check_ecs_task.sh <cluster> <service>
# Exits 0 when stable, 1 when the service does not stabilise within the retry window.
set -euo pipefail

CLUSTER="${1:-${CLUSTER:-}}"
SERVICE="${2:-${SERVICE:-}}"
REGION="${AWS_REGION:-us-east-1}"
RETRIES="${RETRIES:-6}"
DELAY="${DELAY:-30}"

if [[ -z "$CLUSTER" || -z "$SERVICE" ]]; then
  echo "Usage: $0 <cluster> <service>  (or set CLUSTER and SERVICE)" >&2
  exit 2
fi

ecs() { aws ecs --region "$REGION" --output text "$@"; }

for ((attempt = 1; attempt <= RETRIES; attempt++)); do
  read -r desired running taskdef < <(ecs describe-services --cluster "$CLUSTER" --services "$SERVICE" \
    --query 'services[0].[desiredCount,runningCount,taskDefinition]')

  # Tasks that are RUNNING on the service's current task definition
  current=0
  task_arns=$(ecs list-tasks --cluster "$CLUSTER" --service-name "$SERVICE" --desired-status RUNNING --query 'taskArns[]')
  if [[ -n "$task_arns" && "$task_arns" != "None" ]]; then
    # shellcheck disable=SC2086  # task_arns is a whitespace-separated list of ARNs
    current=$(ecs describe-tasks --cluster "$CLUSTER" --tasks $task_arns \
      --query "length(tasks[?lastStatus=='RUNNING' && taskDefinitionArn=='$taskdef'])")
  fi

  echo "[$attempt/$RETRIES] desired=$desired running=$running on-current-taskdef=$current ($taskdef)"
  if [[ "$desired" -gt 0 && "$current" -ge "$desired" ]]; then
    echo "STABLE"
    exit 0
  fi

  if ((attempt < RETRIES)); then
    echo "Not stable yet, retrying in ${DELAY}s..."
    sleep "$DELAY"
  fi
done

echo "UNSTABLE"
exit 1
