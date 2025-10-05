@echo off
echo Starting Chat Messenger Client...
echo.

REM Navigate to client directory and run the client
cd chart-application
echo Starting client...
java -cp "lib/*;lib/socket/*;build/classes" com.raven.main.Main

pause
