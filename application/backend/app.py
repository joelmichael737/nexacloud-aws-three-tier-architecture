
import os
from flask import Flask, jsonify
from flask_cors import CORS
import mysql.connector

app = Flask(__name__)

# Allow requests only from your frontend domain
CORS(app, resources={
    r"/*": {
        "origins": ["https://three-tier.joelcloud.co.in"]
    }
})

db_config = {
    "host": os.environ.get("DB_HOST"),
    "user": os.environ.get("DB_USER"),
    "password": os.environ.get("DB_PASSWORD"),
    "database": os.environ.get("DB_NAME"),
    "connection_timeout": 10
}

@app.route('/login', methods=['GET'])
def login():
    conn = None
    cursor = None

    try:
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor(dictionary=True)

        # Return only non-sensitive user information
        cursor.execute("SELECT id FROM users LIMIT 1")
        user = cursor.fetchone()

        if user:
            return jsonify(user)

        return jsonify({"message": "No users found"}), 404

    except mysql.connector.Error:
        app.logger.exception("Database connection failed")
        return jsonify({"error": "Database connection failed"}), 500

    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
