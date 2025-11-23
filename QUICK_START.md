# E-Gym Quick Start Guide

Get up and running with E-Gym in 5 minutes!

## Prerequisites
- JDK 11+ installed
- MySQL 8.0+ installed
- Apache Tomcat 9.0+ installed
- Eclipse IDE installed

## Quick Setup (5 Steps)

### 1. Clone Repository
```bash
git clone https://github.com/yourusername/E-Gym.git
cd E-Gym
```

### 2. Setup Database
```bash
mysql -u root -p
```
```sql
CREATE DATABASE egym;
USE egym;
SOURCE database/schema.sql;
EXIT;
```

### 3. Configure Database Connection
Edit `src/main/java/com/net/DAO/UserDAO.java` and `TrainerDAO.java`:
```java
static String password = "YOUR_MYSQL_PASSWORD";
```

### 4. Import to Eclipse
1. Open Eclipse
2. File → Import → Existing Projects
3. Select E-Gym folder
4. Click Finish

### 5. Run Application
1. Right-click project
2. Run As → Run on Server
3. Select Tomcat 9.0
4. Open browser: `http://localhost:8080/E-Gym/`

## Test Accounts

### Member Login
```
Email: john@example.com
Password: password123
```

### Trainer Login
```
Email: mike@example.com
Password: trainer123
```

## Common Commands

### Start MySQL
```bash
# Windows
net start MySQL80

# Linux/Mac
sudo systemctl start mysql
```

### Start Tomcat
```bash
# Windows
cd C:\tomcat\bin
startup.bat

# Linux/Mac
cd /opt/tomcat/bin
./startup.sh
```

### Check Application
```bash
curl http://localhost:8080/E-Gym/
```

## Project Structure
```
E-Gym/
├── src/main/
│   ├── java/com/net/
│   │   ├── bean/          # Data models
│   │   └── DAO/           # Database operations
│   └── webapp/
│       ├── DashBoard/     # User dashboard pages
│       ├── WEB-INF/lib/   # Libraries
│       └── *.jsp          # Public pages
├── database/
│   └── schema.sql         # Database schema
└── README.md              # Full documentation
```

## Key Features

✅ User Registration (Member/Trainer)  
✅ Secure Login System  
✅ Personal Dashboard  
✅ Profile Management  
✅ Password Change  
✅ Account Deletion  

## Next Steps

1. ✅ Test registration
2. ✅ Test login
3. ✅ Explore dashboard
4. ✅ Update profile
5. ✅ Change password

## Need Help?

- 📖 Full Documentation: [README.md](README.md)
- 🔧 Setup Guide: [SETUP.md](SETUP.md)
- 🚀 Deployment: [DEPLOYMENT.md](DEPLOYMENT.md)
- 📡 API Docs: [API_DOCUMENTATION.md](API_DOCUMENTATION.md)

## Troubleshooting

**Port 8080 in use?**
```bash
# Change Tomcat port in server.xml
<Connector port="8081" protocol="HTTP/1.1"/>
```

**Database connection error?**
- Check MySQL is running
- Verify credentials in DAO files
- Ensure database 'egym' exists

**404 Error?**
- Verify project deployed to Tomcat
- Check URL: `http://localhost:8080/E-Gym/`
- Restart Tomcat server

## Quick Commands Reference

```bash
# Build WAR file
mvn clean package

# Deploy to Tomcat
cp target/E-Gym.war $CATALINA_HOME/webapps/

# View Tomcat logs
tail -f $CATALINA_HOME/logs/catalina.out

# Backup database
mysqldump -u root -p egym > backup.sql

# Restore database
mysql -u root -p egym < backup.sql
```

Happy coding! 🏋️♂️💪
