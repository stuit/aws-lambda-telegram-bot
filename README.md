# aws-lambda-telegram-bot

This repository is now structured as a SAM project around the existing AWS Lambda
function `webhook`.

## Layout

- `template.yaml`: SAM template for local build and invoke
- `src/webhook/lambda_function.py`: imported Lambda handler code
- `events/event.json`: sample local test event
- `scripts/deploy-existing.sh`: updates the existing Lambda function code in place

## Local use

Build:

```bash
sam build
```

Invoke locally:

```bash
sam local invoke WebhookFunction --event events/event.json
```

Deploy code back to the current Lambda function:

```bash
./scripts/deploy-existing.sh
```

## Important note

`sam deploy` is not used here because the current `webhook` Lambda already exists
outside a CloudFormation stack. A direct SAM deploy would try to create a managed
resource with the same function name and fail.

If you want, the next step can be importing the existing Lambda into a
CloudFormation/SAM stack so future deploys use `sam deploy`.
