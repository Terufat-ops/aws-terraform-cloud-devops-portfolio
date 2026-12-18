
import logging
from flask import Flask, jsonify
from werkzeug.exceptions import HTTPException

# Configure application logging
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(name)s %(message)s"
)

logger = logging.getLogger(__name__)

app = Flask(__name__)


@app.route("/")
def home():
    logger.info("Homepage accessed")
    return """
    <h1>Cloud DevOps Portfolio</h1>
    <p>Project 2: Ansible-Driven Docker Deployment</p>
    <p>Automated deployment using Terraform, Ansible, and Docker on AWS!</p>
    """


@app.route("/health")
def health():
    logger.info("Health check requested")
    return jsonify({
        "status": "healthy",
        "application": "cloud-devops-portfolio"
    })


@app.errorhandler(Exception)
def handle_exception(error):
    # Preserve normal HTTP errors such as 404 and 405
    if isinstance(error, HTTPException):
        return error

    # Log unexpected application errors
    logger.exception("Application error: %s", error)
    return jsonify({"status": "error"}), 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

