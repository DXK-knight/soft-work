@echo off
chcp 65001 >nul
set MYSQL="C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe"
%MYSQL% -uroot -pRoot@1122 --default-character-set=utf8mb4 performance_db < "%~dp0..\Mysql\fix_chinese_data.sql"
echo Done.
pause
