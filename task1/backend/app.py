from flask import Flask , jsonify , request
from flask_cors import CORS

import os


app = Flask(__name__);

CORS(app)

@app.post('/api/data')
def handle_data ():
    data = request.get_json(silent=True) or {}

    superpower = (data.get("superpower") or "").strip()
    galaxy = (data.get("galaxy") or "").strip()
    stay = (data.get("stay") or "").strip()

    if not superpower or not galaxy or not stay:
        return jsonify({
            "message": "superpower, galaxy, and stay are required bro"
        }) , 400 

    return jsonify({
        "message": f"Data received for {superpower} from {galaxy} ({stay})",
        "data": {
            "superpower": superpower,
            "galaxy": galaxy,
            "stay": stay
        }
    }), 201


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)


