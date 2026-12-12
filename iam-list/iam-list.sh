#!/usr/bin/env bash
# Lists every IAM user and the policies that apply to them: attached and inline
# user policies, group memberships, and the policies attached to those groups.
# Usage: ./iam-list.sh [aws-profile]
set -euo pipefail

PROFILE="${1:-${AWS_PROFILE:-default}}"

iam() { aws iam --profile "$PROFILE" "$@"; }

for user in $(iam list-users --query 'Users[].UserName' --output text); do
  printf '\n-------------- %s --------------\n' "$user"

  echo "Attached policies:"
  iam list-attached-user-policies --user-name "$user" --query 'AttachedPolicies[].PolicyName' --output yaml

  echo "Inline policies:"
  iam list-user-policies --user-name "$user" --query 'PolicyNames' --output yaml

  for group in $(iam list-groups-for-user --user-name "$user" --query 'Groups[].GroupName' --output text); do
    echo "Group $group policies:"
    iam list-attached-group-policies --group-name "$group" --query 'AttachedPolicies[].PolicyName' --output yaml
    iam list-group-policies --group-name "$group" --query 'PolicyNames' --output yaml
  done
done
