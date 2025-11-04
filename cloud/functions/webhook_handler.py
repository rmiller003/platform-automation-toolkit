
from flask import Flask, request

app = Flask(__name__)

@app.route('/alert', methods=['POST'])
def handle_alert():
    data = request.json
    print("Received alert:", data)
    return "OK", 200
