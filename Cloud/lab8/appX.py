from flask import Flask, request, jsonify 

app = Flask(__name__)
@app.route('/api', methods=['POST']) 

def api_endpoint():
    choice = request.form.get('choice')
    redirect_url = '' 
    if choice == 'part1':
        redirect_url = 'http://testbucketsamjohnson.s3-website-us-east-1.amazonaws.com' 
    elif choice == 'part2': 
        redirect_url = 'https://xyz.s3.somewhere.amazonaws.com/part2.html' 
    elif choice == 'part3': 
        redirect_url = 'https://xyz.s3.somewhere.amazonaws.com/part3.html' 
    elif choice == 'part4':
        redirect_url = 'https://xyz.s3.somewhere.amazonaws.com/part4.html'
    return jsonify({'redirectUrl': redirect_url}) 

if __name__ == '__main__':
    # Listen for connections from any host
    app.run(debug=True, host='0.0.0.0')

