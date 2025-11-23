# E-Gym API Documentation

Complete reference for all backend endpoints and database operations.

## Table of Contents
- [Authentication](#authentication)
- [User Management](#user-management)
- [Profile Operations](#profile-operations)
- [Database Schema](#database-schema)

---

## Authentication

### User Login
**Endpoint**: `POST /log.jsp`

**Description**: Authenticates user and creates session

**Parameters**:
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| email | String | Yes | User email address |
| password | String | Yes | User password |

**Response**:
- Success: Redirect to `/DashBoard/UserDash.jsp`
- Failure: Redirect to `/login.jsp` with error message

**Session Variables Set**:
- `name`: User's full name
- `email`: User's email address

**Example**:
```html
<form action="log.jsp" method="post">
    <input type="email" name="email" required>
    <input type="password" name="password" required>
    <button type="submit">Login</button>
</form>
```

---

### Member Registration
**Endpoint**: `POST /reg.jsp`

**Description**: Registers new member account

**Parameters**:
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| name | String | Yes | Full name |
| email | String | Yes | Email address (unique) |
| phone | String | Yes | Phone number |
| dob | Date | Yes | Date of birth |
| gender | String | Yes | Gender (male/female/other) |
| password | String | Yes | Account password |

**Response**:
- Success: Alert + Redirect to `/index.jsp`
- Failure: Alert + Redirect to `/UserRegister.jsp`

**Database Operation**:
```java
UserDAO.Register(UserBean)
```

---

### Trainer Registration
**Endpoint**: `POST /treg.jsp`

**Description**: Registers new trainer account

**Parameters**: Same as Member Registration

**Response**:
- Success: Alert + Redirect to `/index.jsp`
- Failure: Alert + Redirect to `/TrainerRegister.jsp`

**Database Operation**:
```java
TrainerDAO.Register(UserBean)
```

**Note**: Role is automatically set to "trainer"

---

### Logout
**Endpoint**: `GET /DashBoard/LogOut.jsp`

**Description**: Invalidates user session and logs out

**Response**: Redirect to `/login.jsp`

**Session**: Completely invalidated

---

## User Management

### Get User Details
**Method**: `UserDAO.getUserDetailsByName(String userName)`

**Description**: Retrieves complete user information

**Parameters**:
- `userName` (String): User's full name

**Returns**: `UserBean` object with all user details

**SQL Query**:
```sql
SELECT * FROM members WHERE name = ?
```

**Fields Returned**:
- id
- name
- email
- phone
- dob
- gender
- password
- role
- join_date

---

### Show All Users
**Method**: `UserDAO.Show()`

**Description**: Retrieves all members from database

**Returns**: `ResultSet` containing all member records

**SQL Query**:
```sql
SELECT * FROM members
```

---

### Show User for Update
**Method**: `UserDAO.ShowUpdate(String email)`

**Description**: Retrieves user details by email for update operations

**Parameters**:
- `email` (String): User's email address

**Returns**: `ResultSet` with user details

**SQL Query**:
```sql
SELECT * FROM members WHERE email = ?
```

---

## Profile Operations

### Update Profile
**Endpoint**: `POST /DashBoard/updateProfile.jsp`

**Description**: Updates user profile information

**Parameters**:
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| name | String | Yes | Updated full name |
| email | String | Yes | Email (readonly) |
| phone | String | Yes | Updated phone |
| dob | Date | Yes | Updated date of birth |
| gender | String | Yes | Updated gender |

**Response**:
- Success: Forward to `Profile.jsp` with success message
- Failure: Forward to `Profile.jsp` with error message

**Database Operation**:
```java
UserDAO.updateUser(UserBean)
```

**SQL Query**:
```sql
UPDATE members SET name=?, phone=?, dob=?, gender=? WHERE email=?
```

---

### Change Password
**Endpoint**: `POST /DashBoard/changePassword.jsp`

**Description**: Updates user password

**Parameters**:
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| currentPassword | String | Yes | Current password |
| newPassword | String | Yes | New password |
| confirmPassword | String | Yes | Password confirmation |

**Validation**:
- New password must match confirm password

**Response**:
- Success: Forward to `Settings.jsp` with success message
- Failure: Forward to `Settings.jsp` with error message

**Database Operation**:
```java
UserDAO.updatePassword(String email, String newPassword)
```

**SQL Query**:
```sql
UPDATE members SET password=? WHERE email=?
```

---

### Delete Account
**Endpoint**: `POST /DashBoard/deleteAccount.jsp`

**Description**: Permanently deletes user account

**Parameters**:
| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| email | String | Yes | User email |
| password | String | Yes | Password confirmation |

**Security**:
- Verifies password before deletion
- Checks session email matches request email

**Response**:
- Success: Invalidate session + Redirect to `/login.jsp?msg=accountdeleted`
- Failure: Forward to `Settings.jsp` with error message

**Database Operation**:
```java
UserDAO.deleteUser(String email, String password)
```

**SQL Queries**:
```sql
-- Verify password
SELECT email FROM members WHERE email = ? AND password = ?

-- Delete user
DELETE FROM members WHERE email = ?
```

---

## Database Schema

### Members Table

**Table Name**: `members`

**Columns**:
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| name | VARCHAR(100) | NOT NULL | User's full name |
| email | VARCHAR(100) | UNIQUE, NOT NULL | Email address |
| phone | VARCHAR(20) | | Phone number |
| dob | DATE | | Date of birth |
| gender | VARCHAR(10) | | Gender |
| password | VARCHAR(255) | NOT NULL | User password |
| role | VARCHAR(20) | DEFAULT 'member' | User role |
| join_date | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Registration date |

**Indexes**:
- PRIMARY KEY on `id`
- UNIQUE INDEX on `email`
- INDEX on `role`

**Sample Data**:
```sql
INSERT INTO members (name, email, phone, dob, gender, password, role) VALUES
('John Doe', 'john@example.com', '1234567890', '1990-01-15', 'male', 'password123', 'member'),
('Jane Smith', 'jane@example.com', '0987654321', '1992-05-20', 'female', 'password123', 'member'),
('Mike Johnson', 'mike@example.com', '5551234567', '1985-08-10', 'male', 'trainer123', 'trainer');
```

---

## DAO Classes

### UserDAO Methods

| Method | Return Type | Description |
|--------|-------------|-------------|
| Login(UserBean) | int | Authenticates user (1=success, 0=fail, -1=error) |
| Register(UserBean) | int | Registers new member |
| getUserDetailsByName(String) | UserBean | Gets user by name |
| Show() | ResultSet | Gets all members |
| ShowUpdate(String) | ResultSet | Gets user by email |
| updateUser(UserBean) | int | Updates user profile |
| updatePassword(String, String) | int | Updates password |
| deleteUser(String, String) | int | Deletes user account |

### TrainerDAO Methods

Same as UserDAO but sets role to "trainer" during registration.

---

## Error Codes

| Code | Description |
|------|-------------|
| 1 | Success |
| 0 | Operation failed |
| -1 | Database error |

---

## Session Management

**Session Attributes**:
- `name`: User's full name (String)
- `email`: User's email address (String)

**Session Timeout**: Default server configuration (typically 30 minutes)

**Session Validation**: All dashboard pages check for valid session

---

## Security Considerations

⚠️ **Current Implementation**:
- Passwords stored in plain text
- No input sanitization
- No CSRF protection
- No rate limiting

✅ **Recommended Improvements**:
- Implement BCrypt password hashing
- Add input validation and sanitization
- Implement CSRF tokens
- Add rate limiting for login attempts
- Use HTTPS in production
- Implement prepared statements (already done)
- Add session timeout handling
- Implement password strength requirements

---

## Testing Endpoints

### Test Login
```bash
curl -X POST http://localhost:8080/E-Gym/log.jsp \
  -d "email=john@example.com&password=password123"
```

### Test Registration
```bash
curl -X POST http://localhost:8080/E-Gym/reg.jsp \
  -d "name=Test User&email=test@example.com&phone=1234567890&dob=1990-01-01&gender=male&password=test123"
```

---

## Response Formats

### Success Response
```javascript
{
  "status": "success",
  "message": "Operation completed successfully",
  "redirect": "/DashBoard/UserDash.jsp"
}
```

### Error Response
```javascript
{
  "status": "error",
  "message": "Operation failed",
  "errorCode": -1
}
```

---

## Version History

- **v1.0** - Initial release with basic CRUD operations
- **v1.1** - Added password change functionality
- **v1.2** - Added account deletion with password verification

---

For more information, see [README.md](README.md) and [SETUP.md](SETUP.md).
