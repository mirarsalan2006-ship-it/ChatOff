@echo off
echo Chat Messenger Setup Verification
echo ================================
echo.

echo [1/5] Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Java is not installed or not in PATH
    echo Please install JDK 8 or higher
    goto :error
)
echo ✅ Java is installed

echo.
echo [2/5] Checking MySQL installation...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: MySQL is not installed or not in PATH
    echo Please install MySQL Server
    goto :error
)
echo ✅ MySQL is installed

echo.
echo [3/5] Testing MySQL connection...
mysql -u root -e "SELECT 1;" >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Cannot connect to MySQL
    echo Please ensure MySQL is running and root user has no password
    echo Try: net start mysql
    goto :error
)
echo ✅ MySQL connection successful

echo.
echo [4/5] Checking database setup...
mysql -u root -e "USE chat_application; SELECT COUNT(*) FROM user;" >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Database 'chat_application' not found or not properly set up
    echo Please run: mysql -u root ^< db/setup_database.sql
    goto :error
)
echo ✅ Database is properly set up

echo.
echo [5/5] Checking project files...
if not exist "server\dist\server.jar" (
    echo ❌ ERROR: Server JAR file not found
    echo Please build the server project first
    goto :error
)
if not exist "chart-application\build\classes" (
    echo ❌ ERROR: Client classes not found
    echo Please build the client project first
    goto :error
)
echo ✅ Project files are present

echo.
echo ================================
echo ✅ All checks passed! 
echo.
echo You can now start the application:
echo 1. Run: start_server.bat
echo 2. Run: start_client.bat (in another window)
echo.
goto :end

:error
echo.
echo ================================
echo ❌ Setup verification failed!
echo Please fix the issues above and run this script again.
echo.
pause
exit /b 1

:end
pause

