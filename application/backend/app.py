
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
    "host": os.environ.get("three-tier-db.c34cemqus2qq.ap-southeast-2.rds.amazonaws.com"),
    "user": os.environ.get("threetieradmin"),
    "password": os.environ.get("nothing07#&"),
    "database": os.environ.get("appdb"),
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
