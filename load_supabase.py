from pathlib import Path
import pandas as pd

def append_to_supabase(engine):
    """Pass an authenticated SQLAlchemy engine for the intended project."""
    script = Path('supabase_append.sql').read_text(encoding='utf-8')
    with engine.begin() as connection:
        for statement in script.strip().split(';\n'):
            result = connection.exec_driver_sql(statement, execution_options={'no_parameters':True})
        checks = pd.DataFrame(result.fetchall(), columns=result.keys())
        if len(checks) != 5 or not checks.csv_rows.eq(checks.matched).all():
            raise ValueError('Stored data differs from the cleaned CSVs.')
    return checks
