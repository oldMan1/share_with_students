"""Shared connection helper for four Class XII Python-MySQL practicals."""
import os
import mysql.connector


def connect_db():
    required = ("MYSQL_HOST", "MYSQL_USER", "MYSQL_PASSWORD", "MYSQL_DATABASE")
    missing = [name for name in required if not os.environ.get(name)]
    if missing:
        raise ValueError("Set environment variables first: " + ", ".join(missing))

    options = {
        "host": os.environ["MYSQL_HOST"],
        "user": os.environ["MYSQL_USER"],
        "password": os.environ["MYSQL_PASSWORD"],
        "database": os.environ["MYSQL_DATABASE"],
        "port": int(os.environ.get("MYSQL_PORT", "3306")),
    }
    ca_file = os.environ.get("MYSQL_SSL_CA")
    if ca_file:
        options["ssl_ca"] = ca_file
        options["ssl_verify_cert"] = True
    return mysql.connector.connect(**options)
