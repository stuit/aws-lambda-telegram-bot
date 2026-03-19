import json


def lambda_handler(event, context):
    print("Received event: " + json.dumps(event, indent=2))
    print("Received context: " + str(context))
    evt_body = json.loads(event["body"])
    print("Received event body: " + json.dumps(evt_body, indent=2))

    chat_id = evt_body["message"]["chat"]["id"]
    text = evt_body["message"].get("text", "")
    message_type = evt_body["message"].get("type", "")

    print("Message type: " + message_type)

    match text:
        case "/send":
            send_message(chat_id, "Hello and welcome to my bot!")
        case "/help":
            send_message(chat_id, "I can do lots of things! Just try me!")
        case _:
            send_message(chat_id, "Unknown command: " + text)

    return {"statusCode": 200}


def send_message(chat_id, message):
    print("Sending message to chat " + str(chat_id) + ": " + message)

