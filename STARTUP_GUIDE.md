# Chat Messenger - Quick Start Guide

## Step-by-Step Setup and Execution

### Prerequisites Check
1. **Java**: Open command prompt and run `java -version` (should show JDK 8 or higher)
2. **MySQL**: Open command prompt and run `mysql --version` (should show MySQL installed)

### Database Setup

1. **Start MySQL Service** (if not already running):
   ```cmd
   net start mysql
   ```
   Or use MySQL Workbench or XAMPP to start MySQL

2. **Test Database Connection**:
   ```cmd
   test_database.bat
   ```
   This will verify MySQL connection and database setup.

3. **If database setup is needed**:
   ```cmd
   mysql -u root < db/setup_database.sql
   ```

### Running the Application

#### Option 1: Automatic Setup (Recommended)
```cmd
start_server.bat
```
Wait for server to start, then in another command window:
```cmd
start_client.bat
```

#### Option 2: Manual Setup

1. **Start Server**:
   ```cmd
   cd server
   java -cp "dist/lib/*;dist/server.jar" com.raven.main.Main
   ```
   You should see: "Server has Start on port : 9999"

2. **Start Client** (in new command window):
   ```cmd
   cd chart-application
   java -cp "lib/*;build/classes" com.raven.main.Main
   ```

### Using the Application

1. **Login/Register**: Use the login form with these test credentials:
   - Username: `admin`, Password: `123`
   - Username: `testuser`, Password: `123`
   - Username: `user1`, Password: `123`

2. **Chat Features**:
   - After login, you'll see the chat interface
   - Select a user from the left panel to start chatting
   - Send text messages and images
   - See online/offline status of users

### Troubleshooting

#### "Cannot connect to database" error:
- Ensure MySQL is running: `net start mysql`
- Check if root user has no password
- Run `mysql -u root -e "SELECT 1;"` to test connection

#### "Server failed to start" error:
- Check if port 9999 is available
- Ensure all JAR files are in the classpath
- Check server console for detailed error messages

#### "Client cannot connect to server" error:
- Ensure server is running first
- Check if server shows "Server has Start on port : 9999"
- Verify firewall is not blocking port 9999

#### "ClassNotFoundException" errors:
- Ensure all required JAR files are in the lib directories
- Check classpath includes all dependencies

### Testing Multiple Users

1. Start the server
2. Open multiple client instances (run `start_client.bat` multiple times)
3. Login with different users in each client
4. Test messaging between users

### File Sharing

- Click the attachment icon in the chat input area
- Select an image file
- The image will be sent to the recipient
- Images are stored in `server/server_data/` directory

### Stopping the Application

- Close client windows to disconnect users
- Close server window to stop the server
- Server will show "Client disconnected" messages as users leave

## Support

If you encounter issues:
1. Check the console output for error messages
2. Verify all prerequisites are installed
3. Ensure database is properly set up
4. Check that ports 3306 (MySQL) and 9999 (Chat Server) are available

