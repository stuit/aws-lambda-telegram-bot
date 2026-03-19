#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FUNCTION_NAME="${FUNCTION_NAME:-webhook}"
REGION="${AWS_REGION:-us-east-1}"
BUILD_DIR="${ROOT_DIR}/.aws-sam/build/WebhookFunction"
ZIP_PATH="${ROOT_DIR}/.aws-sam/webhook.zip"

cd "${ROOT_DIR}"

sam build

rm -f "${ZIP_PATH}"
(
  cd "${BUILD_DIR}"
  zip -qr "${ZIP_PATH}" .
)

aws lambda update-function-code \
  --function-name "${FUNCTION_NAME}" \
  --region "${REGION}" \
  --zip-file "fileb://${ZIP_PATH}"

echo "Updated Lambda code for ${FUNCTION_NAME} in ${REGION}."

