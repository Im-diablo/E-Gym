# E-Gym Management System

A comprehensive web-based gym management system built with Java, JSP, and MySQL that enables members and trainers to manage their fitness journey.

## Features

### For Members
- **User Registration & Authentication** - Secure signup and login system
- **Personal Dashboard** - View workout stats, upcoming classes, and membership details
- **Profile Management** - Update personal information and preferences
- **Account Settings** - Change password and delete account
- **Progress Tracking** - Monitor workouts, calories burned, and achievements

### For Trainers
- **Trainer Registration** - Separate registration portal for fitness trainers
- **Trainer Dashboard** - Manage classes and member interactions
- **Profile Management** - Maintain professional profile information

## Technology Stack

- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 5.3.0
- **Backend**: Java, JSP (JavaServer Pages)
- **Database**: MySQL 8.0+
- **Server**: Apache Tomcat 9.0+
- **Build Tool**: Eclipse IDE

## Prerequisites

- JDK 11 or higher
- Apache Tomcat 9.0+
- MySQL 8.0+
- Eclipse IDE (or any Java IDE)

## Installation

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/E-Gym.git
cd E-Gym
```

### 2. Database Setup
```sql
-- Create database
CREATE DATABASE egym;
USE egym;

-- Create members table
CREATE TABLE members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    dob DATE,
    gender VARCHAR(10),
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'member',
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 3. Configure Database Connection
Update database credentials in:
- `src/main/java/com/net/DAO/UserDAO.java`
- `src/main/java/com/net/DAO/TrainerDAO.java`

```java
static String url = "jdbc:mysql://localhost:3306/egym";
static String username = "root";
static String password = "your_password";
```

### 4. Deploy to Tomcat
1. Import project into Eclipse IDE
2. Configure Apache Tomcat server
3. Right-click project → Run As → Run on Server
4. Access application at `http://localhost:8080/E-Gym/`

## Project Structure

```
E-Gym/
├── src/main/
│   ├── java/com/net/
│   │   ├── bean/
│   │   │   └── UserBean.java          # User data model
│   │   └── DAO/
│   │       ├── UserDAO.java           # Member database operations
│   │       └── TrainerDAO.java        # Trainer database operations
│   └── webapp/
│       ├── DashBoard/
│       │   ├── UserDash.jsp           # Member dashboard
│       │   ├── Profile.jsp            # User profile page
│       │   ├── Settings.jsp           # Account settings
│       │   ├── updateProfile.jsp      # Profile update handler
│       │   ├── deleteAccount.jsp      # Account deletion handler
│       │   └── LogOut.jsp             # Logout handler
│       ├── WEB-INF/
│       │   └── lib/
│       │       └── mysql-connector-j-9.3.0.jar
│       ├── index.jsp                  # Landing page
│       ├── login.jsp                  # Login page
│       ├── log.jsp                    # Login handler
│       ├── UserRegister.jsp           # Member registration
│       ├── reg.jsp                    # Member registration handler
│       ├── TrainerRegister.jsp        # Trainer registration
│       ├── treg.jsp                   # Trainer registration handler
│       ├── gym-auth-styles.css        # Authentication styles
│       └── gym-auth-scripts.js        # Authentication scripts
└── README.md
```

## Usage

### Member Registration
1. Navigate to homepage
2. Click "Join as Member"
3. Fill in registration form
4. Submit to create account

### Trainer Registration
1. Navigate to homepage
2. Click "Become a Trainer"
3. Complete trainer registration form
4. Submit to create trainer account

### Login
1. Click "Login" on homepage
2. Enter email and password
3. Access personalized dashboard

### Profile Management
1. Login to your account
2. Navigate to Profile section
3. Update personal information
4. Save changes

### Account Settings
1. Go to Settings from dashboard
2. Change password or delete account
3. Confirm changes with password

## Security Features

- Password-protected authentication
- Session management for logged-in users
- SQL injection prevention using PreparedStatements
- Password confirmation for account deletion
- Secure logout functionality

## Database Schema

### Members Table
| Column | Type | Description |
|--------|------|-------------|
| id | INT | Primary key, auto-increment |
| name | VARCHAR(100) | User's full name |
| email | VARCHAR(100) | Unique email address |
| phone | VARCHAR(20) | Contact number |
| dob | DATE | Date of birth |
| gender | VARCHAR(10) | Gender (male/female/other) |
| password | VARCHAR(255) | User password |
| role | VARCHAR(20) | User role (member/trainer) |
| join_date | TIMESTAMP | Registration date |

## API Endpoints

### Authentication
- `POST /log.jsp` - User login
- `POST /reg.jsp` - Member registration
- `POST /treg.jsp` - Trainer registration
- `GET /DashBoard/LogOut.jsp` - User logout

### Profile Management
- `POST /DashBoard/updateProfile.jsp` - Update user profile
- `POST /DashBoard/deleteAccount.jsp` - Delete user account

## Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## Future Enhancements

- [ ] Workout plan management
- [ ] Class booking system
- [ ] Payment integration
- [ ] Mobile responsive design improvements
- [ ] Email notifications
- [ ] Admin dashboard
- [ ] Trainer-member messaging
- [ ] Workout progress charts
- [ ] Diet plan management
- [ ] Attendance tracking

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

Project Link: [https://github.com/yourusername/E-Gym](https://github.com/yourusername/E-Gym)

## Acknowledgments

- Bootstrap for UI components
- Font Awesome for icons
- MySQL for database management
- Apache Tomcat for server deployment
