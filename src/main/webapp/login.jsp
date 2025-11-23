<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FitZone - Login</title>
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
                        <h1 class="brand-title">FitZone</h1>
                        <p class="brand-subtitle">Transform Your Body, Transform Your Life</p>
                        
                        <ul class="feature-list">
                            <li><i class="fas fa-check-circle"></i> Professional Training Programs</li>
                            <li><i class="fas fa-check-circle"></i> State-of-the-Art Equipment</li>
                            <li><i class="fas fa-check-circle"></i> Personalized Workout Plans</li>
                            <li><i class="fas fa-check-circle"></i> Nutrition Guidance</li>
                            <li><i class="fas fa-check-circle"></i> Progress Tracking</li>
                        </ul>
                        
                        <div class="mt-4">
                            <p class="mb-2" style="opacity: 0.9;">New to FitZone?</p>
                            <a href="register.jsp" class="btn btn-outline-light btn-lg">
                                <i class="fas fa-user-plus me-2"></i>Create Account
                            </a>
                        </div>
                    </div>
                </div>
                
                <!-- Login Form Section -->
                <div class="col-lg-7 form-section">
                    <div class="form-container fade-in">
                        <div class="text-center mb-4">
                            <h2 class="form-title">Welcome Back!</h2>
                            <p class="form-subtitle">Sign in to access your fitness journey</p>
                        </div>
                        
                        <!-- Display error message if login fails -->
                        <% 
                        String errorMessage = (String) request.getAttribute("errorMessage");
                        if (errorMessage != null) {
                        %>
                            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                <i class="fas fa-exclamation-triangle me-2"></i>
                                <%= errorMessage %>
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        <% } %>
                        
                        <% 
                        String msg = request.getParameter("msg");
                        if (msg != null && msg.equals("accountdeleted")) {
                        %>
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                Your account has been successfully deleted.
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                        <% } %>
                      
                        <form action="log.jsp" method="post">
                            <div class="form-group mb-2">
                                <label class="form-label">Email Address</label>
                                <p class="text-muted">Please enter your email address.</p>
                                <input type="email" class="form-control" name="email" required 
                                       placeholder="Enter your email address"
                                       value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                            </div>
                            
                            <div class="form-group mb-2">
                                <label class="form-label">Password</label>
                                <p class="text-muted">Please enter your password.</p>
                                <div class="password-input">
                                    <input type="password" class="form-control" name="password" required 
                                           placeholder="Enter your password" id="loginPassword">
                                    <button type="button" class="password-toggle" onclick="togglePassword('loginPassword', this)">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100 mb-3">
                                <i class="fas fa-sign-in-alt me-2"></i>Sign In to E-Gym
                            </button>
                        </form>
                        
                        <div class="text-center mt-4">
                            <p class="text-muted mb-0">
                                Don't have an account? 
                                <a href="UserRegister.jsp" class="register-link">
                                    <strong>Join as a Member</strong>
                                </a> | 
                                <a href="TrainerRegister.jsp" class="register-link">
                                    <strong>Join as a Trainer</strong>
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