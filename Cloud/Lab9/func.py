import json
import requests

def lambda_handler(event, context):
    # Extract query parameters from the event
    query_params = event.get('queryStringParameters', {})

    # Construct the URL to the Flask app running on the EC2 instance
    ec2_instance_ip = '54.147.224.130'  # Replace with your EC2 instance's public IP
    port = 5000  # The port your Flask app is running on
    path = '/api/resource'  # Adjust the path based on your Flask app's endpoint

    # Construct the full URL
    url = f'http://{ec2_instance_ip}:{port}{path}'
    
    try:
        # Send a GET request to the Flask app
        response = requests.get(url, params=query_params)

        # Return the response from the Flask app
        return {
            'statusCode': response.status_code,
            'body': response.text,
            'headers': {
                'Content-Type': 'application/json',
            },
        }
    except requests.exceptions.RequestException as e:
        return {
            'statusCode': 500,
            'body': json.dumps({'message': 'Error connecting to EC2 instance', 'error': str(e)}),
        }