import pandas as pd
from sqlalchemy import create_engine, text

DB_PATH = r"C:\Task2_SQL\customer_churn.db"

def get_engine(db_path=DB_PATH):
    """Connect to the SQLite database."""
    return create_engine(f"sqlite:///{db_path}")

def run_query(query, params=None, db_path=DB_PATH):
    """Run a SELECT query and return a pandas table."""
    engine = get_engine(db_path)
    with engine.connect() as connection:
        return pd.read_sql(text(query), connection, params=params)

def run_command(command, db_path=DB_PATH):
    """Run CREATE, DROP or INSERT commands."""
    engine = get_engine(db_path)
    with engine.begin() as connection:
        connection.execute(text(command))
