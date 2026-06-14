# -*- coding: utf-8 -*-
"""以 UTF-8 执行 reseed_demo_data.sql"""
import subprocess
import sys

SQL_PATH = r"e:\下载的文件\EPMSystem\Mysql\reseed_demo_data.sql"
MYSQL = r"C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe"
PASSWORD = "Root@1122"

with open(SQL_PATH, "r", encoding="utf-8") as f:
    sql = f.read()

proc = subprocess.run(
    [MYSQL, "-uroot", f"-p{PASSWORD}", "--default-character-set=utf8mb4", "performance_db"],
    input=sql,
    text=True,
    encoding="utf-8",
    capture_output=True,
)
print(proc.stdout)
if proc.stderr:
    print(proc.stderr, file=sys.stderr)
sys.exit(proc.returncode)
