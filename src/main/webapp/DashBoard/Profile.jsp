<%@ page import="com.net.DAO.UserDAO" %>
<%@ page import="com.net.bean.UserBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Gym Profile</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #FF6B35;
            --secondary-color: #2E294E;
            --accent-color: #1B998B;
            --light-color: #F7FFF7;
            --dark-color: #2E294E;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .sidebar {
            background: var(--secondary-color);
            color: white;
            min-height: 100vh;
        }
        
        .sidebar .brand {
            background: rgba(0, 0, 0, 0.2);
            padding: 20px 15px;
        }
        
        .sidebar .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 5px;
            transition: all 0.3s;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background: rgba(255, 255, 255, 0.1);
            color: white;
        }
        
        .sidebar .nav-link i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }
        
        .main-content {
            padding: 20px;
        }
        
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
        }
        
        .card-header {
            background: linear-gradient(45deg, var(--primary-color), #FF8E6E);
            color: white;
            border-radius: 10px 10px 0 0 !important;
            font-weight: bold;
        }
        
        .profile-header {
            background: linear-gradient(45deg, var(--secondary-color), #3D3A63);
            color: white;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .profile-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid white;
            background-color: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            color: var(--secondary-color);
            margin: 0 auto 20px;
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: #e55a24;
            border-color: #e55a24;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 107, 53, 0.25);
        }
        
        .nav-tabs .nav-link {
            color: var(--secondary-color);
            border: none;
            padding: 10px 20px;
            border-radius: 0;
            font-weight: 500;
        }
        
        .nav-tabs .nav-link.active {
            color: var(--primary-color);
            border-bottom: 3px solid var(--primary-color);
            background: transparent;
        }
        
        .tab-content {
            padding: 20px 0;
        }
        
        .edit-icon {
            cursor: pointer;
            color: var(--primary-color);
            transition: all 0.3s;
        }
        
        .edit-icon:hover {
            transform: scale(1.2);
        }
    </style>
</head>
<body>
    <%
    // Check if user is logged in
    String userName = (String) session.getAttribute("name");
    if (userName == null) {
        response.sendRedirect("../login.jsp");
    }
    
    UserBean userDetails = UserDAO.getUserDetailsByName(userName);
    
    SimpleDateFormat formatter = new SimpleDateFormat("dd MMMM yyyy");
    String currentDate = formatter.format(new Date());
    
    String userEmail = userDetails.getEmail();
    String userPhone = userDetails.getPhone();
    String userDob = userDetails.getDob();
    String userGender = userDetails.getGender();
    String joinDate = userDetails.getJoin_date();
    %>

    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 d-md-block sidebar collapse">
                <div class="brand d-flex align-items-center mb-3">
                    <i class="fas fa-dumbbell me-2"></i>
                    <h4 class="m-0">E-Gym</h4>
                </div>
                <div class="position-sticky">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link" href="UserDash.jsp">
                                <i class="fas fa-tachometer-alt"></i>
                                Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="#">
                                <i class="fas fa-user"></i>
                                Profile
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Settings.jsp">
                                <i class="fas fa-cog"></i>
                                Settings
                            </a>
                        </li>
                        <li class="nav-item mt-2">
                            <a class="nav-link text-danger" href="LogOut.jsp">
                                <i class="fas fa-sign-out-alt"></i>
                                Logout
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Main Content -->
            <div class="col-md-9 ms-sm-auto col-lg-10 px-md-4 main-content">
                <!-- Display success or error messages -->
                <% 
                String successMessage = (String) request.getAttribute("successMessage");
                String errorMessage = (String) request.getAttribute("errorMessage");
                
                if (successMessage != null) {
                %>
                    <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
                        <i class="fas fa-check-circle me-2"></i><%= successMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <% 
                }
                
                if (errorMessage != null) {
                %>
                    <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
                        <i class="fas fa-exclamation-circle me-2"></i><%= errorMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <% 
                }
                %>
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">My Profile</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <span class="text-muted"><i class="far fa-calendar me-1"></i> <%= currentDate %></span>
                        </div>
                    </div>
                </div>

                <!-- Profile Content -->
                <div class="row">
                    <div class="col-lg-4">
                        <div class="card mb-4">
                            <div class="card-body text-center">
                                <div class="profile-img">
                                    <i class="fas fa-user"></i>
                                </div>
                                <h3 class="my-3"><%= userName %></h3>
                                <p class="text-muted mb-1">Premium Member</p>
                                <p class="text-muted mb-4">Member since: <%= joinDate %></p>
                                <div class="d-flex justify-content-center mb-2">
                                    <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#uploadPhotoModal">
                                        <i class="fas fa-camera me-2"></i>Change Photo
                                    </button>
                                </div>
                            </div>
                        </div>
                        
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-medal me-2"></i>Achievements</h5>
                            </div>
                            <div class="card-body">
                                <div class="d-flex align-items-center mb-3">
                                    <div class="bg-primary rounded-circle p-2 me-3" style="color: white;">
                                        <i class="fas fa-award"></i>
                                    </div>
                                    <div>
                                        <h6 class="mb-0">First Workout</h6>
                                        <small class="text-muted">Completed your first workout</small>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center mb-3">
                                    <div class="bg-success rounded-circle p-2 me-3" style="color: white;">
                                        <i class="fas fa-fire"></i>
                                    </div>
                                    <div>
                                        <h6 class="mb-0">Calorie Crusher</h6>
                                        <small class="text-muted">Burned 5,000+ calories</small>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center">
                                    <div class="bg-warning rounded-circle p-2 me-3" style="color: white;">
                                        <i class="fas fa-clock"></i>
                                    </div>
                                    <div>
                                        <h6 class="mb-0">Dedicated Member</h6>
                                        <small class="text-muted">Visited gym 10+ times</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-lg-8">
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-user-edit me-2"></i>Personal Information</h5>
                            </div>
                            <div class="card-body">
                                        <form id="profileForm" action="updateProfile.jsp" method="post">
                                            <div class="row mb-3">
                                                <div class="col-sm-3">
                                                    <label class="form-label">Full Name</label>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="input-group">
                                                        <input type="text" class="form-control" name="name" value="<%= userName %>">
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row mb-3">
                                                <div class="col-sm-3">
                                                    <label class="form-label">Email</label>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="input-group">
                                                        <input type="email" class="form-control" name="email" value="<%= userEmail %>" readonly>
                                                        <small class="form-text text-muted w-100">Email cannot be changed as it's your unique identifier.</small>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row mb-3">
                                                <div class="col-sm-3">
                                                    <label class="form-label">Phone</label>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="input-group">
                                                        <input type="tel" class="form-control" name="phone" value="<%= userPhone %>">
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row mb-3">
                                                <div class="col-sm-3">
                                                    <label class="form-label">Date of Birth</label>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="input-group">
                                                        <input type="date" class="form-control" name="dob" value="<%= userDob %>">
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row mb-3">
                                                <div class="col-sm-3">
                                                    <label class="form-label">Gender</label>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="input-group">
                                                        <select class="form-control" name="gender">
                                                            <option value="male" <%= "male".equalsIgnoreCase(userGender) ? "selected" : "" %>>Male</option>
                                                            <option value="female" <%= "female".equalsIgnoreCase(userGender) ? "selected" : "" %>>Female</option>
                                                            <option value="other" <%= "other".equalsIgnoreCase(userGender) ? "selected" : "" %>>Other</option>
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-sm-3"></div>
                                                <div class="col-sm-9">
                                                   <button type="submit" id="saveProfileBtn" class="btn btn-primary w-100 mb-3">
                                                        <i class="fas fa-user-edit me-2"></i>Update Your E-Gym Account
                                                    </button>
                                                </div>
                                            </div>
                                        </form>
                            </div>
                        </div>
                        
                        <div class="card mb-4">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-bell me-2"></i>Notification Preferences</h5>
                            </div>
                            <div class="card-body">
                                <div class="form-check form-switch mb-3">
                                    <input class="form-check-input" type="checkbox" id="emailNotifications" checked>
                                    <label class="form-check-label" for="emailNotifications">Email Notifications</label>
                                    <p class="text-muted small">Receive emails about your account, workouts, and promotions</p>
                                </div>
                                <div class="form-check form-switch mb-3">
                                    <input class="form-check-input" type="checkbox" id="smsNotifications">
                                    <label class="form-check-label" for="smsNotifications">SMS Notifications</label>
                                    <p class="text-muted small">Receive text messages about upcoming classes and important updates</p>
                                </div>
                                <div class="form-check form-switch">
                                    <input class="form-check-input" type="checkbox" id="marketingNotifications" checked>
                                    <label class="form-check-label" for="marketingNotifications">Marketing Communications</label>
                                    <p class="text-muted small">Receive updates about special offers, new features, and promotions</p>
                                </div>
                                <button type="button" class="btn btn-primary mt-3">
                                    <i class="fas fa-save me-2"></i>Save Preferences
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Upload Photo Modal -->
    <div class="modal fade" id="uploadPhotoModal" tabindex="-1" aria-labelledby="uploadPhotoModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="uploadPhotoModalLabel">Upload Profile Photo</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="photoUpload" class="form-label">Select a photo</label>
                        <input class="form-control" type="file" id="photoUpload" accept="image/*">
                    </div>
                    <div class="text-center mt-4 mb-3">
                        <div style="width: 150px; height: 150px; border-radius: 50%; background-color: #e9ecef; margin: 0 auto; display: flex; align-items: center; justify-content: center;">
                            <i class="fas fa-user" style="font-size: 60px; color: #6c757d;"></i>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary">Upload</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
    <script>
        // Function to toggle edit mode for form fields
        function toggleEdit(inputId) {
            const input = document.getElementById(inputId);
            const saveBtn = document.getElementById('saveProfileBtn');
            
            if (input.disabled) {
                input.disabled = false;
                input.focus();
                saveBtn.disabled = false;
            } else {
                input.disabled = true;
            }
        }
        
        // Initialize the page
        // Auto-dismiss alerts after 5 seconds
        document.addEventListener('DOMContentLoaded', function() {
            // No need for this event listener since the form has a submit button
            // document.getElementById('saveProfileBtn').addEventListener('click', function() {
            //     document.getElementById('profileForm').submit();
            // });
        });
        
        // Auto-dismiss alerts after 5 seconds
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000);
        });
    </script>
</body>
</html>