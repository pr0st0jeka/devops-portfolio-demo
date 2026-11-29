from flask import Flask, jsonify
import os
import time

app = Flask(__name__)

START_TIME = time.time()


@app.route("/")
def home():
    return jsonify({
        "message": "DevOps Portfolio Demo API",
        "status": "running",
        "version": os.getenv("APP_VERSION", "1.0.0"),
    })


@app.route("/health")
def health():
    """Used by Kubernetes liveness/readiness probes."""
    return jsonify({"status": "healthy"}), 200


@app.route("/metrics")
def metrics():
    """Basic metrics endpoint (Prometheus-style would use prometheus_client)."""
    uptime = round(time.time() - START_TIME, 2)
    return jsonify({"uptime_seconds": uptime})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
