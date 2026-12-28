
from flask import Flask, render_template, jsonify
from datetime import datetime, timezone

# Initialize Flask application
app = Flask(__name__)


# Home page
@app.route("/")
def home():
    return render_template("index.html")


# Application health check
@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "Automated Deployment Project",
        "timestamp": datetime.now(timezone.utc).isoformat()
    }), 200


# Start Flask server
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=False)
