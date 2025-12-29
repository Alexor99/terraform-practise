#!/bin/bash

# Check if var ENV_NAME exists 
if [ -z "$ENV_NAME" ]; then
  echo "Error: ENV_NAME is not set"
  exit 1
fi

# Configure PARAM_NAME
PARAM_NAME="/app/$ENV_NAME"

# Fetching parameters from SSM Parameter Store for $PARAM_NAME
KEY_VALUE=$(aws ssm get-parameters-by-path --path "$PARAM_NAME" --region "${AWS_REGION:-us-east-1}" --query 'Parameters[].{Name:Name,Value:Value}' --output text | awk -v prefix="$PARAM_NAME/" '{sub(prefix, "", $1); print $1 "=" $2}')

# Save result to file .env
echo "$KEY_VALUE" > .env

# Uploading vars from file .env to environment
set -a
source .env
set +a

# Run Node.js app
exec node app.js