# Chat Messenger Application

A Java-based chat application using Socket.IO for real-time messaging with MySQL database integration.

## Features

- User Registration and Login
- Real-time text messaging
- Image file sharing
- Online/Offline user status
- Modern Swing UI with FlatLaf theme

## Prerequisites

1. **Java Development Kit (JDK) 8 or higher**
2. **MySQL Server** (installed and running)
3. **MySQL Connector/J** (included in the project)

## Database Setup

1. Make sure MySQL server is running on `localhost:3306`
2. Create a MySQL user `root` with no password (or update the connection string in `DatabaseConnection.java`)
3. Run the database setup script:
   ```sql
   mysql -u root < db/setup_database.sql
   ```

## Project Structure

```
Chat Messenger/
├── chart-application/     # Client application (Swing GUI)
├── server/               # Server application (Socket.IO server)
├── db/                   # Database scripts
│   ├── chat_application.sql
│   ├── chatoff.sql
│   └── setup_database.sql
├── start_server.bat      # Server startup script
└── start_client.bat      # Client startup script
```

## How to Run

### Method 1: Using Batch Scripts (Windows)

1. **Start the Server:**
   ```cmd
   start_server.bat
   ```
   This will:
   - Check MySQL connection
   - Setup the database
   - Start the server on port 9999

2. **Start the Client:**
   ```cmd
   start_client.bat
   ```
   This will start the client application

### Method 2: Manual Execution

1. **Start Server:**
   ```cmd
   cd server
   java -cp "dist/lib/*;dist/server.jar" com.raven.main.Main
   ```

2. **Start Client:**
   ```cmd
   cd chart-application
   java -cp "lib/*;build/classes" com.raven.main.Main
   ```

## Default Login Credentials

The database setup script creates these test users:
- Username: `admin`, Password: `123`
- Username: `testuser`, Password: `123`
- Username: `user1`, Password: `123`

## Troubleshooting

### Database Connection Issues
- Ensure MySQL is running on port 3306
- Check if the root user has no password (or update `DatabaseConnection.java`)
- Verify the database `chat_application` exists

### Server Won't Start
- Check if port 9999 is available
- Ensure all required JAR files are in the classpath
- Check server console for error messages

### Client Connection Issues
- Ensure the server is running before starting the client
- Check if the server is accessible on `localhost:9999`

## Configuration

### Database Configuration
Edit `server/src/com/raven/connection/DatabaseConnection.java`:
```java
String server = "localhost";
String port = "3306";
String database = "chat_application";
String userName = "root";
String password = ""; // Update if your MySQL has a password
```

### Server Configuration
The server runs on port 9999 by default. To change this, edit the `PORT_NUMBER` constant in:
- `server/src/com/raven/service/Service.java`
- `chart-application/src/com/raven/service/Service.java`

## Development

### Building from Source
1. Use NetBeans or your preferred IDE
2. Import the project folders as separate projects
3. Build both server and client projects
4. Ensure all dependencies are in the classpath

### Dependencies
- **Socket.IO Java Client** (for client)
- **Netty Socket.IO** (for server)
- **FlatLaf** (for modern UI theme)
- **MySQL Connector/J** (for database connectivity)
- **Jackson** (for JSON processing)

## License

This project is for educational purposes.

echo "# ChatOff" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/mirarsalan2006-ship-it/ChatOff.git
git push -u origin main