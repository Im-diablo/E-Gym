# E-Gym Setup Guide

Complete step-by-step guide to set up and run the E-Gym Management System.

## Prerequisites

### Required Software
- **JDK 11 or higher** - [Download](https://www.oracle.com/java/technologies/downloads/)
- **Apache Tomcat 9.0+** - [Download](https://tomcat.apache.org/download-90.cgi)
- **MySQL 8.0+** - [Download](https://dev.mysql.com/downloads/mysql/)
- **Eclipse IDE for Enterprise Java** - [Download](https://www.eclipse.org/downloads/)

## Step 1: Install Prerequisites

### Install JDK
1. Download JDK from Oracle website
2. Run installer and follow instructions
3. Set JAVA_HOME environment variable
4. Verify installation: `java -version`

### Install MySQL
1. Download MySQL installer
2. Run installer and set root password
3. Start MySQL service
4. Verify installation: `mysql --version`

### Install Apache Tomcat
1. Download Tomcat zip file
2. Extract to desired location (e.g., C:\tomcat)
3. Set CATALINA_HOME environment variable
4. Verify by running startup.bat/startup.sh

### Install Eclipse IDE
1. Download Eclipse IDE for Enterprise Java Developers
2. Extract and run eclipse.exe
3. Select workspace directory

## Step 2: Database Setup

### Create Database
1. Open MySQL Command Line or MySQL Workbench
2. Login with root credentials
3. Run the following commands:

```sql
CREATE DATABASE egym;
USE egym;
```

### Import Schema
Navigate to project database folder and run:
```bash
mysql -u root -p egym < database/schema.sql
```

Or manually execute the SQL file in MySQL Workbench.

### Verify Database
```sql
USE egym;
SHOW TABLES;
SELECT * FROM members;
```

## Step 3: Configure Database Connection

### Update UserDAO.java
File: `src/main/java/com/net/DAO/UserDAO.java`

```java
static String url = "jdbc:mysql://localhost:3306/egym";
static String username = "root";
static String password = "YOUR_MYSQL_PASSWORD";
```

### Update TrainerDAO.java
File: `src/main/java/com/net/DAO/TrainerDAO.java`

```java
static String url = "jdbc:mysql://localhost:3306/egym";
static String username = "root";
static String password = "YOUR_MYSQL_PASSWORD";
```

## Step 4: Import Project into Eclipse

1. Open Eclipse IDE
2. File → Import → Existing Projects into Workspace
3. Select project root directory
4. Click Finish

## Step 5: Configure Tomcat in Eclipse

1. Window → Preferences → Server → Runtime Environments
2. Click Add → Apache Tomcat v9.0
3. Browse to Tomcat installation directory
4. Click Finish

## Step 6: Add Project to Tomcat

1. Right-click on project
2. Run As → Run on Server
3. Select Tomcat server
4. Click Finish

## Step 7: Access Application

Open browser and navigate to:
```
http://localhost:8080/E-Gym/
```

## Default Test Accounts

### Member Account
- Email: john@example.com
- Password: password123

### Trainer Account
- Email: mike@example.com
- Password: trainer123

## Troubleshooting

### Port Already in Use
If port 8080 is occupied:
1. Open Tomcat server.xml
2. Change port from 8080 to 8081
3. Restart server

### Database Connection Error
- Verify MySQL service is running
- Check database credentials in DAO files
- Ensure MySQL JDBC driver is in WEB-INF/lib

### 404 Error
- Verify project is deployed to Tomcat
- Check project context path
- Ensure all JSP files are in correct location

### ClassNotFoundException
- Verify MySQL connector JAR is in WEB-INF/lib
- Clean and rebuild project
- Restart Tomcat server

## Project Structure Verification

Ensure your project has this structure:
```
E-Gym/
├── src/main/
│   ├── java/com/net/
│   │   ├── bean/UserBean.java
│   │   └── DAO/
│   │       ├── UserDAO.java
│   │       └── TrainerDAO.java
│   └── webapp/
│       ├── DashBoard/
│       ├── WEB-INF/lib/mysql-connector-j-9.3.0.jar
│       └── index.jsp
└── database/schema.sql
```

## Next Steps

1. Test member registration
2. Test trainer registration
3. Test login functionality
4. Explore dashboard features
5. Test profile updates
6. Test account deletion

## Support

For issues or questions:
- Check troubleshooting section
- Review error logs in Tomcat/logs
- Open GitHub issue with details

## Security Notes

⚠️ **Important**: Before deploying to production:
- Change default database password
- Implement password hashing (BCrypt)
- Add input validation
- Enable HTTPS
- Configure proper session timeout
- Add CSRF protection

Happy coding! 🏋️‍♂️
