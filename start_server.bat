@echo off
echo Starting Chat Messenger Server...
echo.

REM Check if MySQL is running
echo Checking MySQL connection...
mysql -u root -e "SELECT 1;" >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not running or not accessible!
    echo Please make sure MySQL is installed and running.
    echo Default connection: root user with no password
    pause
    exit /b 1
)

echo MySQL is accessible.

REM Setup database
echo Setting up database...
mysql -u root < db/setup_database.sql
if %errorlevel% neq 0 (
    echo ERROR: Failed to setup database!
    pause
    exit /b 1
)

echo Database setup completed.

REM Navigate to server directory and run the server
cd server
echo Starting server...
java -cp "dist/lib/*;dist/server.jar" com.raven.main.Main

pause

