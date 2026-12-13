import pyodbc

SERVER = r"RajaAhmad01\SQLEXPRESS"
DATABASE = "CricketMgtSystem_Proj"

def connect():
    available = pyodbc.drivers()
    driver = next(
        (name for name in ("ODBC Driver 18 for SQL Server", "ODBC Driver 17 for SQL Server", "SQL Server")
         if name in available),
        None,
    )
    if not driver:
        raise RuntimeError(
            "SQL Server ODBC Driver was not found. Install Microsoft ODBC Driver 17 or 18."
        )

    connection_string = (
        f"DRIVER={{{driver}}};"
        f"SERVER={SERVER};"
        f"DATABASE={DATABASE};"
        "Trusted_Connection=yes;"
    )
    if "18" in driver:
        connection_string += "TrustServerCertificate=yes;"

    return pyodbc.connect(connection_string, timeout=10)

def query(sql, params=()):
                                                                         
    with connect() as con:
        cur = con.cursor()
        cur.execute(sql, tuple(params))
        return [list(row) for row in cur.fetchall()]

def execute(sql, params=()):
                                                                       
    with connect() as con:
        cur = con.cursor()
        cur.execute(sql, tuple(params))
        con.commit()
