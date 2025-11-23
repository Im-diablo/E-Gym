# E-Gym Deployment Guide

Complete guide for deploying E-Gym Management System to production.

## Table of Contents
- [Pre-Deployment Checklist](#pre-deployment-checklist)
- [Local Deployment](#local-deployment)
- [Production Deployment](#production-deployment)
- [Cloud Deployment](#cloud-deployment)
- [Post-Deployment](#post-deployment)

---

## Pre-Deployment Checklist

### Security
- [ ] Implement password hashing (BCrypt/Argon2)
- [ ] Add input validation and sanitization
- [ ] Implement CSRF protection
- [ ] Configure HTTPS/SSL
- [ ] Set secure session cookies
- [ ] Add rate limiting
- [ ] Remove debug statements
- [ ] Change default database credentials
- [ ] Implement SQL injection prevention
- [ ] Add XSS protection headers

### Configuration
- [ ] Update database connection strings
- [ ] Configure email settings
- [ ] Set proper session timeout
- [ ] Configure logging
- [ ] Set up error pages
- [ ] Configure backup strategy
- [ ] Set environment variables

### Testing
- [ ] Run all functional tests
- [ ] Perform security testing
- [ ] Load testing
- [ ] Browser compatibility testing
- [ ] Mobile responsiveness testing
- [ ] Database backup/restore testing

### Documentation
- [ ] Update README.md
- [ ] Document API endpoints
- [ ] Create user manual
- [ ] Document deployment process
- [ ] Create troubleshooting guide

---

## Local Deployment

### Step 1: Prepare Environment
```bash
# Install required software
- JDK 11+
- Apache Tomcat 9.0+
- MySQL 8.0+
```

### Step 2: Configure Database
```sql
CREATE DATABASE egym;
USE egym;
SOURCE database/schema.sql;
```

### Step 3: Update Configuration
Edit `src/main/java/com/net/DAO/UserDAO.java`:
```java
static String url = "jdbc:mysql://localhost:3306/egym";
static String username = "root";
static String password = "your_secure_password";
```

### Step 4: Build Project
```bash
# Using Eclipse
Right-click project → Export → WAR file

# Or using Maven (if configured)
mvn clean package
```

### Step 5: Deploy to Tomcat
```bash
# Copy WAR file to Tomcat webapps
cp E-Gym.war /path/to/tomcat/webapps/

# Start Tomcat
cd /path/to/tomcat/bin
./startup.sh  # Linux/Mac
startup.bat   # Windows
```

### Step 6: Verify Deployment
```bash
# Access application
http://localhost:8080/E-Gym/
```

---

## Production Deployment

### Option 1: Traditional Server

#### 1. Server Setup
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Java
sudo apt install openjdk-11-jdk -y

# Install MySQL
sudo apt install mysql-server -y

# Install Tomcat
sudo apt install tomcat9 -y
```

#### 2. Configure MySQL
```bash
# Secure MySQL installation
sudo mysql_secure_installation

# Create database
sudo mysql -u root -p
CREATE DATABASE egym;
CREATE USER 'egymuser'@'localhost' IDENTIFIED BY 'strong_password';
GRANT ALL PRIVILEGES ON egym.* TO 'egymuser'@'localhost';
FLUSH PRIVILEGES;
EXIT;

# Import schema
mysql -u egymuser -p egym < database/schema.sql
```

#### 3. Configure Tomcat
```bash
# Edit server.xml for HTTPS
sudo nano /etc/tomcat9/server.xml

# Add SSL connector
<Connector port="8443" protocol="HTTP/1.1"
           maxThreads="150" SSLEnabled="true">
    <SSLHostConfig>
        <Certificate certificateKeystoreFile="/path/to/keystore.jks"
                     type="RSA" />
    </SSLHostConfig>
</Connector>
```

#### 4. Deploy Application
```bash
# Copy WAR file
sudo cp E-Gym.war /var/lib/tomcat9/webapps/

# Set permissions
sudo chown tomcat:tomcat /var/lib/tomcat9/webapps/E-Gym.war

# Restart Tomcat
sudo systemctl restart tomcat9
```

#### 5. Configure Firewall
```bash
# Allow HTTP and HTTPS
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw allow 8080/tcp
sudo ufw enable
```

---

### Option 2: Docker Deployment

#### 1. Create Dockerfile
```dockerfile
FROM tomcat:9.0-jdk11

# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR file
COPY E-Gym.war /usr/local/tomcat/webapps/ROOT.war

# Expose port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
```

#### 2. Create docker-compose.yml
```yaml
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: rootpassword
      MYSQL_DATABASE: egym
      MYSQL_USER: egymuser
      MYSQL_PASSWORD: egympassword
    volumes:
      - mysql_data:/var/lib/mysql
      - ./database/schema.sql:/docker-entrypoint-initdb.d/schema.sql
    ports:
      - "3306:3306"

  tomcat:
    build: .
    ports:
      - "8080:8080"
    depends_on:
      - mysql
    environment:
      DB_HOST: mysql
      DB_PORT: 3306
      DB_NAME: egym
      DB_USER: egymuser
      DB_PASSWORD: egympassword

volumes:
  mysql_data:
```

#### 3. Deploy with Docker
```bash
# Build and start containers
docker-compose up -d

# View logs
docker-compose logs -f

# Stop containers
docker-compose down
```

---

## Cloud Deployment

### AWS Deployment

#### 1. EC2 Instance Setup
```bash
# Launch EC2 instance (Ubuntu 20.04)
# Connect via SSH
ssh -i your-key.pem ubuntu@your-ec2-ip

# Follow traditional server setup steps
```

#### 2. RDS Database Setup
```bash
# Create RDS MySQL instance
# Update connection string in application
jdbc:mysql://your-rds-endpoint:3306/egym
```

#### 3. Load Balancer Configuration
```bash
# Create Application Load Balancer
# Configure target groups
# Add SSL certificate
```

---

### Azure Deployment

#### 1. Create App Service
```bash
# Create Web App
az webapp create --resource-group myResourceGroup \
  --plan myAppServicePlan --name myEGymApp \
  --runtime "TOMCAT|9.0-jre11"
```

#### 2. Deploy Application
```bash
# Deploy WAR file
az webapp deploy --resource-group myResourceGroup \
  --name myEGymApp --src-path E-Gym.war \
  --type war
```

#### 3. Configure Database
```bash
# Create Azure Database for MySQL
# Update connection string
```

---

### Google Cloud Platform

#### 1. App Engine Deployment
```yaml
# app.yaml
runtime: java11
instance_class: F2

handlers:
- url: /.*
  script: auto
```

```bash
# Deploy to App Engine
gcloud app deploy
```

---

## Post-Deployment

### 1. Monitoring Setup
```bash
# Install monitoring tools
- Application Performance Monitoring (APM)
- Log aggregation (ELK Stack)
- Uptime monitoring
- Database monitoring
```

### 2. Backup Configuration
```bash
# MySQL backup script
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
mysqldump -u egymuser -p egym > /backups/egym_$DATE.sql
```

### 3. SSL Certificate
```bash
# Using Let's Encrypt
sudo apt install certbot
sudo certbot --apache -d yourdomain.com
```

### 4. Performance Optimization
```bash
# Enable Tomcat compression
<Connector port="8080" protocol="HTTP/1.1"
           compression="on"
           compressionMinSize="2048"
           noCompressionUserAgents="gozilla, traviata"
           compressableMimeType="text/html,text/xml,text/plain,text/css,text/javascript,application/javascript,application/json"/>
```

### 5. Logging Configuration
```xml
<!-- log4j2.xml -->
<?xml version="1.0" encoding="UTF-8"?>
<Configuration status="WARN">
    <Appenders>
        <File name="File" fileName="logs/egym.log">
            <PatternLayout pattern="%d{yyyy-MM-dd HH:mm:ss} %-5p %c{1}:%L - %m%n"/>
        </File>
    </Appenders>
    <Loggers>
        <Root level="info">
            <AppenderRef ref="File"/>
        </Root>
    </Loggers>
</Configuration>
```

---

## Rollback Procedure

### If Deployment Fails
```bash
# Stop Tomcat
sudo systemctl stop tomcat9

# Remove new WAR
sudo rm /var/lib/tomcat9/webapps/E-Gym.war
sudo rm -rf /var/lib/tomcat9/webapps/E-Gym/

# Restore previous version
sudo cp /backups/E-Gym-previous.war /var/lib/tomcat9/webapps/E-Gym.war

# Restore database
mysql -u egymuser -p egym < /backups/egym_backup.sql

# Start Tomcat
sudo systemctl start tomcat9
```

---

## Health Checks

### Application Health
```bash
# Check if application is running
curl http://localhost:8080/E-Gym/

# Check database connection
mysql -u egymuser -p -e "SELECT 1 FROM members LIMIT 1;"

# Check Tomcat status
sudo systemctl status tomcat9
```

---

## Troubleshooting

### Common Issues

**Issue**: Application not starting
```bash
# Check Tomcat logs
tail -f /var/log/tomcat9/catalina.out

# Check for port conflicts
sudo netstat -tulpn | grep 8080
```

**Issue**: Database connection failed
```bash
# Verify MySQL is running
sudo systemctl status mysql

# Test connection
mysql -u egymuser -p -h localhost egym
```

**Issue**: Out of memory
```bash
# Increase Tomcat memory
# Edit /etc/default/tomcat9
JAVA_OPTS="-Xms512M -Xmx2048M"
```

---

## Maintenance

### Regular Tasks
- Daily: Check logs for errors
- Weekly: Review performance metrics
- Monthly: Update dependencies
- Quarterly: Security audit
- Yearly: Disaster recovery test

---

## Support

For deployment issues:
- Check logs in `/var/log/tomcat9/`
- Review application logs
- Contact system administrator
- Open GitHub issue

---

**Last Updated**: 2024-01-15
