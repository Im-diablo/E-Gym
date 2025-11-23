<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>E-Gym - Transform Your Fitness Journey</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #FF6B35;
            --secondary-color: #2E294E;
            --accent-color: #1B998B;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background-color: var(--secondary-color) !important;
            padding: 1rem 0;
        }
        
        .navbar-brand {
            color: var(--primary-color) !important;
            font-size: 1.8rem;
            font-weight: bold;
        }
        
        .nav-link {
            color: white !important;
            font-weight: 500;
        }
        
        .nav-link:hover {
            color: var(--primary-color) !important;
        }
        
        .hero {
            background: linear-gradient(135deg, var(--secondary-color) 0%, rgba(255, 107, 53, 0.1) 100%);
            color: white;
            padding: 100px 0;
            text-align: center;
        }
        
        .hero h1 {
            font-size: 3rem;
            font-weight: bold;
            margin-bottom: 1rem;
            color: var(--primary-color);
        }
        
        .btn-custom {
            padding: 0.8rem 2rem;
            border-radius: 25px;
            font-weight: 600;
            text-decoration: none;
            margin: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .btn-primary-custom {
            background-color: var(--primary-color);
            color: white;
            border: none;
        }
        
        .btn-primary-custom:hover {
            background-color: #e55a2b;
            transform: translateY(-2px);
        }
        
        .btn-secondary-custom {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }
        
        .btn-secondary-custom:hover {
            background-color: white;
            color: var(--secondary-color);
        }
        
        .btn-accent-custom {
            background-color: var(--accent-color);
            color: white;
            border: none;
        }
        
        .btn-accent-custom:hover {
            background-color: #16837a;
            transform: translateY(-2px);
        }
        
        .features {
            padding: 80px 0;
            background-color: #f8f9fa;
        }
        
        .feature-card {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
            height: 100%;
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
        }
        
        .feature-icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }
        
        .stats {
            background-color: var(--secondary-color);
            color: white;
            padding: 60px 0;
            text-align: center;
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: var(--primary-color);
        }
        
        .cta-section {
            background-color: var(--primary-color);
            color: white;
            padding: 80px 0;
            text-align: center;
        }
        
        .footer {
            background-color: var(--secondary-color);
            color: white;
            padding: 40px 0 20px;
        }
        
        .footer h5 {
            color: var(--primary-color);
            margin-bottom: 1rem;
        }
        
        .footer a {
            color: rgba(255, 255, 255, 0.7);
            text-decoration: none;
        }
        
        .footer a:hover {
            color: var(--primary-color);
        }
        
        .social-icons a {
            display: inline-block;
            width: 40px;
            height: 40px;
            background-color: rgba(255, 107, 53, 0.2);
            border-radius: 50%;
            text-align: center;
            line-height: 40px;
            margin-right: 10px;
            transition: all 0.3s ease;
        }
        
        .social-icons a:hover {
            background-color: var(--primary-color);
        }
        
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2rem;
            }
            
            .btn-custom {
                display: block;
                margin: 0.5rem auto;
                width: 200px;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="#home">
                <i class="fas fa-dumbbell me-2"></i>E-Gym
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#home">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#contact">Contact</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="hero">
        <div class="container">
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <h1>Transform Your Fitness Journey</h1>
                    <p class="lead mb-4">Join E-Gym today and unlock your potential with personalized training and expert guidance.</p>
                    <div>
                        <a href="login.jsp" class="btn btn-custom btn-primary-custom">
                            <i class="fas fa-sign-in-alt me-2"></i>Login
                        </a>
                        <a href="UserRegister.jsp" class="btn btn-custom btn-secondary-custom">
                            <i class="fas fa-user-plus me-2"></i>Join as Member
                        </a>
                        <a href="TrainerRegister.jsp" class="btn btn-custom btn-accent-custom">
                            <i class="fas fa-user-tie me-2"></i>Become a Trainer
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="features">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-8 mx-auto text-center">
                    <h2 class="display-5 fw-bold mb-3">Why Choose E-Gym?</h2>
                    <p class="lead text-muted">Experience the future of fitness with our platform.</p>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-user-friends"></i>
                        </div>
                        <h4>Personal Training</h4>
                        <p>Connect with certified trainers for personalized workout plans.</p>
                    </div>
                </div>
                <div class="col-lg-4 mb-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h4>Progress Tracking</h4>
                        <p>Monitor your fitness journey with detailed analytics and reports.</p>
                    </div>
                </div>
                <div class="col-lg-4 mb-4">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        <h4>Mobile Access</h4>
                        <p>Access your workouts anytime, anywhere with our platform.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="stat-number">5000+</div>
                    <div>Active Members</div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="stat-number">200+</div>
                    <div>Certified Trainers</div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="stat-number">50K+</div>
                    <div>Workouts Completed</div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="stat-number">98%</div>
                    <div>Success Rate</div>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h2 class="display-5 fw-bold mb-4">About E-Gym</h2>
                    <p class="lead mb-4">E-Gym connects members with professional trainers and provides the tools needed for fitness success.</p>
                    <p>Our mission is to make professional fitness guidance accessible to everyone.</p>
                </div>
                <div class="col-lg-6 text-center">
                    <i class="fas fa-heartbeat" style="font-size: 6rem; color: var(--primary-color);"></i>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="cta-section">
        <div class="container">
            <h2 class="mb-4">Ready to Start Your Fitness Journey?</h2>
            <p class="lead mb-4">Join thousands of members who have transformed their lives with E-Gym.</p>
            <div>
                <a href="UserRegister.jsp" class="btn btn-light btn-lg me-3">
                    <i class="fas fa-user-plus me-2"></i>Join as Member
                </a>
                <a href="TrainerRegister.jsp" class="btn btn-outline-light btn-lg">
                    <i class="fas fa-user-tie me-2"></i>Become a Trainer
                </a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer id="contact" class="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 mb-4">
                    <h5><i class="fas fa-dumbbell me-2"></i>E-Gym</h5>
                    <p>Transform your fitness journey with professional guidance and personalized training.</p>
                    <div class="social-icons">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="col-lg-4 mb-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="#home">Home</a></li>
                        <li><a href="#features">Features</a></li>
                        <li><a href="#about">About</a></li>
                        <li><a href="#contact">Contact</a></li>
                    </ul>
                </div>
                <div class="col-lg-4 mb-4">
                    <h5>Contact Info</h5>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-phone me-2"></i>+1 (555) 123-4567</li>
                        <li><i class="fas fa-envelope me-2"></i>info@egym.com</li>
                        <li><i class="fas fa-map-marker-alt me-2"></i>123 Fitness Street</li>
                    </ul>
                </div>
            </div>
            <hr>
            <div class="text-center">
                <p>&copy; 2024 E-Gym. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script>
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.style.backgroundColor = 'rgba(46, 41, 78, 0.95)';
            } else {
                navbar.style.backgroundColor = 'var(--secondary-color)';
            }
        });
    </script>
</body>
</html>