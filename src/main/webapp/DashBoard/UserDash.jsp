<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Gym Dashboard</title>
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
            width: 100px;
            height: 100px;
            border-radius: 50%;
            border: 4px solid white;
            background-color: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: var(--secondary-color);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: #e55a24;
            border-color: #e55a24;
        }
        
        .stat-card {
            text-align: center;
            padding: 15px;
        }
        
        .stat-card i {
            font-size: 30px;
            margin-bottom: 10px;
            color: var(--primary-color);
        }
        
        .stat-card .stat-value {
            font-size: 24px;
            font-weight: bold;
        }
        
        .stat-card .stat-label {
            color: #6c757d;
            font-size: 14px;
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
    
    // Get current date
    SimpleDateFormat formatter = new SimpleDateFormat("dd MMMM yyyy");
    String currentDate = formatter.format(new Date());
    
    // Default values (in a real app, these would come from the database)
    String userEmail = "user@example.com";
    String userPhone = "1234567890";
    String userDob = "01/01/1990";
    String userGender = "Male";
    String joinDate = "01/01/2023";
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
                            <a class="nav-link active" href="#">
                                <i class="fas fa-tachometer-alt"></i>
                                Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Profile.jsp">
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
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">Dashboard</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <div class="btn-group me-2">
                            <span class="text-muted"><i class="far fa-calendar me-1"></i> <%= currentDate %></span>
                        </div>
                    </div>
                </div>

                <!-- Profile Header -->
                <div class="profile-header d-flex align-items-center">
                    <div class="profile-img me-4">
                        <i class="fas fa-user"></i>
                    </div>
                    <div>
                        <h2>Welcome, <%= userName %>!</h2>
                        <p class="mb-0">Member since: <%= joinDate %></p>
                    </div>
                </div>

                <!-- Stats Row -->
                <div class="row mb-4">
                    <div class="col-md-3">
                        <div class="card stat-card">
                            <i class="fas fa-calendar-check"></i>
                            <div class="stat-value">12</div>
                            <div class="stat-label">Workouts Completed</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card">
                            <i class="fas fa-fire-alt"></i>
                            <div class="stat-value">5,280</div>
                            <div class="stat-label">Calories Burned</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card">
                            <i class="fas fa-clock"></i>
                            <div class="stat-value">8.5</div>
                            <div class="stat-label">Hours Trained</div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card stat-card">
                            <i class="fas fa-trophy"></i>
                            <div class="stat-value">3</div>
                            <div class="stat-label">Achievements</div>
                        </div>
                    </div>
                </div>

                <!-- Main Content Rows -->
                <div class="row">
                    <!-- Personal Information -->
                    <div class="col-md-6 mb-4">
                        <div class="card h-100">
                            <div class="card-header d-flex justify-content-between align-items-center">
                                <h5 class="mb-0"><i class="fas fa-user-circle me-2"></i>Personal Information</h5>
                                <button class="btn btn-sm btn-light"><i class="fas fa-edit"></i></button>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label class="text-muted">Full Name</label>
                                    <p class="mb-0 fw-bold"><%= userName %></p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Email</label>
                                    <p class="mb-0 fw-bold"><%= userEmail %></p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Phone</label>
                                    <p class="mb-0 fw-bold"><%= userPhone %></p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Date of Birth</label>
                                    <p class="mb-0 fw-bold"><%= userDob %></p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Gender</label>
                                    <p class="mb-0 fw-bold"><%= userGender %></p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Upcoming Classes -->
                    <div class="col-md-6 mb-4">
                        <div class="card h-100">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-calendar me-2"></i>Upcoming Classes</h5>
                            </div>
                            <div class="card-body">
                                <div class="list-group">
                                    <a href="#" class="list-group-item list-group-item-action">
                                        <div class="d-flex w-100 justify-content-between">
                                            <h6 class="mb-1">Yoga Basics</h6>
                                            <small>Today, 5:00 PM</small>
                                        </div>
                                        <p class="mb-1">Instructor: Sarah Johnson</p>
                                        <small class="text-muted">Studio 2</small>
                                    </a>
                                    <a href="#" class="list-group-item list-group-item-action">
                                        <div class="d-flex w-100 justify-content-between">
                                            <h6 class="mb-1">HIIT Training</h6>
                                            <small>Tomorrow, 6:30 AM</small>
                                        </div>
                                        <p class="mb-1">Instructor: Mike Peterson</p>
                                        <small class="text-muted">Main Gym</small>
                                    </a>
                                    <a href="#" class="list-group-item list-group-item-action">
                                        <div class="d-flex w-100 justify-content-between">
                                            <h6 class="mb-1">Strength Training</h6>
                                            <small>Wed, 7:00 PM</small>
                                        </div>
                                        <p class="mb-1">Instructor: David Clark</p>
                                        <small class="text-muted">Weight Room</small>
                                    </a>
                                </div>
                                <div class="text-center mt-3">
                                    <a href="#" class="btn btn-sm btn-primary">View All Classes</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Recent Workouts -->
                    <div class="col-md-6 mb-4">
                        <div class="card h-100">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-dumbbell me-2"></i>Recent Workouts</h5>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-hover">
                                        <thead>
                                            <tr>
                                                <th>Date</th>
                                                <th>Workout</th>
                                                <th>Duration</th>
                                                <th>Calories</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>May 15</td>
                                                <td>Upper Body</td>
                                                <td>45 min</td>
                                                <td>320</td>
                                            </tr>
                                            <tr>
                                                <td>May 13</td>
                                                <td>Cardio</td>
                                                <td>30 min</td>
                                                <td>280</td>
                                            </tr>
                                            <tr>
                                                <td>May 10</td>
                                                <td>Lower Body</td>
                                                <td>50 min</td>
                                                <td>400</td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="text-center mt-3">
                                    <a href="#" class="btn btn-sm btn-primary">View Workout History</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Membership Details -->
                    <div class="col-md-6 mb-4">
                        <div class="card h-100">
                            <div class="card-header">
                                <h5 class="mb-0"><i class="fas fa-id-card me-2"></i>Membership Details</h5>
                            </div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <label class="text-muted">Membership Type</label>
                                    <p class="mb-0 fw-bold">Premium</p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Status</label>
                                    <p class="mb-0"><span class="badge bg-success">Active</span></p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Start Date</label>
                                    <p class="mb-0 fw-bold">January 1, 2023</p>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted">Renewal Date</label>
                                    <p class="mb-0 fw-bold">January 1, 2024</p>
                                </div>
                                <div class="text-center mt-4">
                                    <a href="#" class="btn btn-primary">Manage Membership</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</body>
</html>