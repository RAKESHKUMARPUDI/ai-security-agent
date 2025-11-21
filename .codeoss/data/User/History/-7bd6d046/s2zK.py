# app.py
import os
from flask import Flask, request, jsonify
from agent import SecurityGPTAgent # Import your main logic
from flask_cors import CORS

# Initialize Flask app
app = Flask(__name__)
CORS(app)

# Initialize the agent globally (so it only happens once per instance)
try:
    security_agent = SecurityGPTAgent()
except Exception as e:
    # Handle failure to initialize clients (e.g., missing project ID, bad permissions)
    print(f"FATAL ERROR during agent initialization: {e}")
    # You may want to return an error status check here later
    security_agent = None

@app.route('/query', methods=['POST'])
def handle_request():
    """Endpoint to receive a user question and return the analysis."""
    if not security_agent:
        return jsonify({"status": "Error", "message": "Agent failed to initialize. Check Cloud Run logs and IAM permissions."}), 500
        
    try:
        data = request.get_json()
        if not data or 'question' not in data:
            return jsonify({"status": "Error", "message": "Missing 'question' in request body."}), 400

        user_question = data['question']
        
        # Execute the security analysis chain
        result = security_agent.handle_query(user_question)
        
        return jsonify(result)
    
    except Exception as e:
        return jsonify({"status": "Error", "message": f"An unexpected error occurred: {e}"}), 500

if __name__ == '__main__':
    # Cloud Run defaults to port 8080
    # The 'host' must be '0.0.0.0' for Cloud Run
    app.run(debug=True, host='0.0.0.0', port=int(os.environ.get('PORT', 8080)))