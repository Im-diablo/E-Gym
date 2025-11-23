# How to Run E-Gym

## Quick Steps

### 1. Setup Database (2 minutes)
```bash
# Open MySQL Command Line or MySQL Workbench
mysql -u root -p

# Run these commands:
CREATE DATABASE egym;
USE egym;
SOURCE d:/eclipse/projects/E-Gym/database/schema.sql;
EXIT;
```

### 2. Configure Database Password (30 seconds)
Open these 2 files and change the password:

**File 1**: `src/main/java/com/net/DAO/UserDAO.java`
```java
static String password = "YOUR_MYSQL_PASSWORD";  // Line 11
```

**File 2**: `src/main/java/com/net/DAO/TrainerDAO.java`
```java
static String password = "YOUR_MYSQL_PASSWORD";  // Line 11
```

### 3. Run in Eclipse (1 minute)
1. Right-click on project **E-Gym**
2. Select **Run As** → **Run on Server**
3. Choose **Tomcat v9.0 Server**
4. Click **Finish**

### 4. Open Browser
```
http://localhost:8080/E-Gym/
```

## Test Accounts

**Member Login:**
- Email: `john@example.com`
- Password: `password123`

**Trainer Login:**
- Email: `mike@example.com`
- Password: `trainer123`

## Troubleshooting

**MySQL not running?**
```bash
# Windows
net start MySQL80

# Check if running
netstat -an | findstr 3306
```

**Port 8080 already in use?**
- Stop other applications using port 8080
- Or change Tomcat port in Eclipse Server settings

**Database connection error?**
- Verify MySQL is running
- Check password in UserDAO.java and TrainerDAO.java
- Ensure database 'egym' exists

**404 Error?**
- Wait 10 seconds for deployment
- Refresh browser
- Check Tomcat console for errors

## That's It!
You should now see the E-Gym homepage. Register a new account or use test accounts to login.
