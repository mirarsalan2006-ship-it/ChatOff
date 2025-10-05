@echo off
echo Testing Database Connection...
echo.

REM Test MySQL connection
mysql -u root -e "USE chat_application; SELECT 'Database connection successful!' as Status;"
if %errorlevel% neq 0 (
    echo ERROR: Cannot connect to MySQL database!
    echo Please ensure:
    echo 1. MySQL is running
    echo 2. Root user has no password (or update connection settings)
    echo 3. Database 'chat_application' exists
    pause
    exit /b 1
)

echo.
echo Testing database tables...
mysql -u root -e "USE chat_application; SELECT COUNT(*) as UserCount FROM user; SELECT COUNT(*) as UserAccountCount FROM user_account;"
if %errorlevel% neq 0 (
    echo ERROR: Database tables not found!
    echo Please run: mysql -u root ^< db/setup_database.sql
    pause
    exit /b 1
)

echo.
echo Database test completed successfully!
echo You can now start the server and client applications.
pause

