<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join Now</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="gym-auth-styles.css" rel="stylesheet">
</head>
<body>
    <div class="background-animation"></div>
    
    <div class="main-container">
        <div class="auth-card">
            <div class="row g-0 h-100">
                <!-- Brand Section -->
                <div class="col-lg-5 brand-section">
                    <div class="floating-elements">
                        <i class="fas fa-dumbbell floating-icon"></i>
                        <i class="fas fa-heartbeat floating-icon"></i>
                        <i class="fas fa-trophy floating-icon"></i>
                        <i class="fas fa-bolt floating-icon"></i>
                    </div>
                    
                    <div class="position-relative z-index-2">
                        <div class="brand-logo">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <h1 class="brand-title">E-Gym</h1>
                        <p class="brand-subtitle">Your Fitness Journey Starts Here</p>
                        
                        <div class="membership-benefits">
                            <h4 class="mb-3" style="color: var(--accent-color);">Why Choose FitZone?</h4>
                            <ul class="feature-list">
                                <li><i class="fas fa-medal"></i> Certified Personal Trainers</li>
                                <li><i class="fas fa-clock"></i> 24/7 Gym Access</li>
                                <li><i class="fas fa-mobile-alt"></i> Mobile App Integration</li>
                                <li><i class="fas fa-users"></i> Group Fitness Classes</li>
                                <li><i class="fas fa-apple-alt"></i> Nutrition Counseling</li>
                                <li><i class="fas fa-chart-line"></i> Progress Analytics</li>
                            </ul>
                        </div>
                        
                        <div class="mt-4">
                            <p class="mb-2" style="opacity: 0.9;">Already a member?</p>
                            <a href="login.jsp" class="btn btn-outline-light btn-lg">
                                <i class="fas fa-sign-in-alt me-2"></i>Sign In
                            </a>
                        </div>
                    </div>
                </div>
                
                <!-- Registration Form Section -->
                <div class="col-lg-7 form-section">
                    <div class="form-container fade-in">
                        <div class="text-center mb-4">
                            <div class="badge bg-success mb-2 fs-6">TRAINER REGISTRATION</div>
                            <h2 class="form-title">Join FitZone Today!</h2>
                            <p class="form-subtitle">Create your account and start your transformation</p>
                        </div>
                        
                        <!-- Display success/error messages -->
                        <% 
                        String successMessage = (String) request.getAttribute("successMessage");
                        String errorMessage = (String) request.getAttribute("errorMessage");
                        
                        if (successMessage != null) {
                        %>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <i class="fas fa-check-circle me-2"></i>
                                <%= successMessage %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <% if (errorMessage != null) { %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                <%= errorMessage %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <form action="treg.jsp" method="post" id="registrationForm">
                            <div class="form-group mb-2">
                                <label class="form-label">Name</label>
                                <p class="text-muted">Please enter your full name.</p>
                                <input type="text" class="form-control" name="name" required 
                                       placeholder="Enter name">
                            </div>

                            <div class="form-group mb-2">
                                <label class="form-label">Email Address</label>
                                <p class="text-muted">Please enter your email address.</p>
                                <input type="email" class="form-control" name="email" required 
                                       placeholder="Enter your email address">
                            </div>
                            
                            <div class="form-group mb-2">
                                <label class="form-label">Phone Number</label>
                                <p class="text-muted">Please enter your phone number.</p>
                                <input type="tel" class="form-control" name="phone" required 
                                       placeholder="Enter your phone number">
                            </div>
                            
                            <div class="row mb-2">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Date of Birth</label>
                                        <p class="text-muted">Please select your date of birth.</p>
                                        <input type="date" class="form-control" name="dob" required>
                                    </div>
                                </div>
                                 <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Gender</label>
                                        <p class="text-muted">Please select your gender.</p>
                                        <select class="form-control" name="gender" required>
                                            <option value="">Select Gender</option>
                                            <option value="male" <%= "male".equals(request.getParameter("gender")) ? "selected" : "" %>>Male</option>
                                            <option value="female" <%= "female".equals(request.getParameter("gender")) ? "selected" : "" %>>Female</option>
                                            <option value="other" <%= "other".equals(request.getParameter("gender")) ? "selected" : "" %>>Other</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="form-group mb-2">
                                <label class="form-label">Password</label>
                                <p class="text-muted">Please create a strong password.</p>
                                <input type="password" class="form-control" name="password" required 
                                       placeholder="Create a strong password" id="registerPassword">
                            </div>
                            
                            <div class="form-group mb-2">
                                <label class="form-label">Confirm Password</label>
                                <p class="text-muted">Please confirm your password.</p>
                                <input type="password" class="form-control" name="confirmPassword" required 
                                       placeholder="Confirm your password" id="confirmPassword">
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100 mb-3">
                                <i class="fas fa-user-plus me-2"></i>Create Your E-Gym Account
                            </button>
                        </form>
                        
                        <div class="text-center mt-4">
                            <p class="text-muted mb-0">
                                Already have an account? 
                                <a href="login.jsp" class="register-link">
                                    <strong>Sign In Here</strong>
                                </a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script src="gym-auth-scripts.js"></script>
</body>
</html>