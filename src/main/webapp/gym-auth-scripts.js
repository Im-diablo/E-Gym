// FitZone Gym Authentication Scripts

// Initialize when document is ready
document.addEventListener('DOMContentLoaded', function() {
    initializeFormValidation();
    initializePasswordStrength();
    initializePasswordMatch();
    initializeFormAnimations();
    initializeSocialLogin();
    initializeFormSwitching();
    initializeRememberMe();
    initializeForgotPassword();
    initializeAccountLocking();
    initializeFormPersistence();
});

// Form Validation
function initializeFormValidation() {
    'use strict';
    
    // Get all forms that need validation
    const forms = document.querySelectorAll('.needs-validation');
    
    // Loop over them and prevent submission
    Array.prototype.slice.call(forms).forEach(function(form) {
        form.addEventListener('submit', function(event) {
            event.preventDefault();
            event.stopPropagation();
            
            // Custom validations
            let isValid = true;
            
            // Age validation for registration forms
            if (form.id === 'registerForm') {
                isValid = validateAge() && isValid;
                isValid = validatePasswordStrength() && isValid;
                isValid = validatePasswordMatch() && isValid;
            }
            
            // Check form validity
            if (!form.checkValidity() || !isValid) {
                // Highlight first invalid field
                const firstInvalid = form.querySelector('.is-invalid, :invalid');
                if (firstInvalid) {
                    firstInvalid.focus();
                    firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
                }
                showMessage('Please correct the errors in the form.', 'danger');
            } else {
                // Form is valid, proceed with submission
                handleFormSubmission(form);
            }
            
            form.classList.add('was-validated');
        }, false);
    });
    
    // Real-time validation for email
    const emailInputs = document.querySelectorAll('input[type="email"]');
    emailInputs.forEach(input => {
        input.addEventListener('blur', function() {
            validateEmail(this);
        });
        input.addEventListener('input', debounce(function() {
            validateEmail(this);
        }, 500));
    });
    
    // Real-time validation for phone
    const phoneInputs = document.querySelectorAll('input[type="tel"]');
    phoneInputs.forEach(input => {
        input.addEventListener('input', function() {
            // Only allow numbers and limit to 10 digits
            this.value = this.value.replace(/\D/g, '').slice(0, 10);
            validatePhone(this);
        });
    });
    
    // Real-time validation for names
    const nameInputs = document.querySelectorAll('input[name="firstName"], input[name="lastName"]');
    nameInputs.forEach(input => {
        input.addEventListener('input', function() {
            // Only allow letters and spaces
            this.value = this.value.replace(/[^A-Za-z\s]/g, '');
            validateName(this);
        });
    });
    
    // Emergency contact validation
    const emergencyInputs = document.querySelectorAll('input[name="emergencyContact"]');
    emergencyInputs.forEach(input => {
        input.addEventListener('input', function() {
            this.value = this.value.replace(/\D/g, '').slice(0, 10);
            validatePhone(this);
        });
    });
}

// Email validation with additional checks
function validateEmail(input) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const disposableEmailDomains = ['10minutemail.com', 'tempmail.org', 'guerrillamail.com'];
    const isValidFormat = emailRegex.test(input.value);
    const isDisposable = disposableEmailDomains.some(domain => input.value.toLowerCase().includes(domain));
    
    if (input.value === '') {
        input.classList.remove('is-valid', 'is-invalid');
        return true;
    }
    
    if (isValidFormat && !isDisposable) {
        input.classList.remove('is-invalid');
        input.classList.add('is-valid');
        // Check if email is already registered (simulate API call)
        checkEmailAvailability(input);
        return true;
    } else {
        input.classList.remove('is-valid');
        input.classList.add('is-invalid');
        const feedback = input.parentNode.querySelector('.invalid-feedback');
        if (feedback) {
            if (!isValidFormat) {
                feedback.textContent = 'Please enter a valid email address.';
            } else if (isDisposable) {
                feedback.textContent = 'Disposable email addresses are not allowed.';
            }
        }
        return false;
    }
}

// Check email availability (simulate API call)
function checkEmailAvailability(input) {
    if (input.form && input.form.id === 'registerForm') {
        // Simulate API call with timeout
        setTimeout(() => {
            // Simulate some emails as already taken
            const takenEmails = ['test@example.com', 'admin@fitzone.com', 'user@demo.com'];
            if (takenEmails.includes(input.value.toLowerCase())) {
                input.classList.remove('is-valid');
                input.classList.add('is-invalid');
                const feedback = input.parentNode.querySelector('.invalid-feedback');
                if (feedback) {
                    feedback.textContent = 'This email is already registered. Please use a different email or try logging in.';
                }
            }
        }, 1000);
    }
}

// Phone validation
function validatePhone(input) {
    const phoneRegex = /^[0-9]{10}$/;
    const isValid = phoneRegex.test(input.value);
    
    if (input.value === '') {
        input.classList.remove('is-valid', 'is-invalid');
        return true;
    }
    
    if (isValid) {
        input.classList.remove('is-invalid');
        input.classList.add('is-valid');
        return true;
    } else {
        input.classList.remove('is-valid');
        input.classList.add('is-invalid');
        return false;
    }
}

// Name validation
function validateName(input) {
    const nameRegex = /^[A-Za-z\s]{2,30}$/;
    const isValid = nameRegex.test(input.value);
    
    if (input.value === '') {
        input.classList.remove('is-valid', 'is-invalid');
        return true;
    }
    
    if (isValid) {
        input.classList.remove('is-invalid');
        input.classList.add('is-valid');
        return true;
    } else {
        input.classList.remove('is-valid');
        input.classList.add('is-invalid');
        return false;
    }
}

// Password strength checker
function initializePasswordStrength() {
    const passwordInput = document.getElementById('registerPassword');
    if (passwordInput) {
        passwordInput.addEventListener('input', checkPasswordStrength);
    }
}

function checkPasswordStrength() {
    const password = document.getElementById('registerPassword').value;
    const strengthFill = document.getElementById('strengthFill');
    const strengthText = document.getElementById('strengthText');
    
    if (!strengthFill || !strengthText) return false;
    
    let strength = 0;
    let feedback = [];
    
    // Length check
    if (password.length >= 8) {
        strength += 1;
    } else {
        feedback.push('8+ characters');
    }
    
    // Uppercase check
    if (/[A-Z]/.test(password)) {
        strength += 1;
    } else {
        feedback.push('uppercase letter');
    }
    
    // Lowercase check
    if (/[a-z]/.test(password)) {
        strength += 1;
    } else {
        feedback.push('lowercase letter');
    }
    
    // Number check
    if (/\d/.test(password)) {
        strength += 1;
    } else {
        feedback.push('number');
    }
    
    // Special character check
    if (/[@$!%*?&]/.test(password)) {
        strength += 1;
    } else {
        feedback.push('special character');
    }
    
    // Common password check
    const commonPasswords = ['password', '123456', 'qwerty', 'abc123', 'password123'];
    if (commonPasswords.includes(password.toLowerCase())) {
        strength = Math.max(0, strength - 2);
        feedback.push('avoid common passwords');
    }
    
    // Update strength meter
    const percentage = (strength / 5) * 100;
    strengthFill.style.width = percentage + '%';
    
    // Update strength text and color
    let strengthLabel = '';
    let strengthClass = '';
    
    switch (strength) {
        case 0:
        case 1:
            strengthLabel = 'Very Weak';
            strengthClass = 'strength-weak';
            break;
        case 2:
            strengthLabel = 'Weak';
            strengthClass = 'strength-weak';
            break;
        case 3:
            strengthLabel = 'Fair';
            strengthClass = 'strength-fair';
            break;
        case 4:
            strengthLabel = 'Good';
            strengthClass = 'strength-good';
            break;
        case 5:
            strengthLabel = 'Strong';
            strengthClass = 'strength-strong';
            break;
    }
    
    strengthText.textContent = strengthLabel;
    if (feedback.length > 0 && password.length > 0) {
        strengthText.textContent += ` (Need: ${feedback.join(', ')})`;
    }
    strengthFill.className = 'strength-fill ' + strengthClass;
    
    // Update validation state
    const passwordInput = document.getElementById('registerPassword');
    if (strength >= 4) {
        passwordInput.classList.remove('is-invalid');
        passwordInput.classList.add('is-valid');
    } else if (password.length > 0) {
        passwordInput.classList.remove('is-valid');
        passwordInput.classList.add('is-invalid');
    }
    
    // Check password match if confirm password has value
    checkPasswordMatch();
    
    return strength >= 4;
}

function validatePasswordStrength() {
    const password = document.getElementById('registerPassword');
    if (!password) return true;
    
    return checkPasswordStrength();
}

// Password match checker
function initializePasswordMatch() {
    const confirmPasswordInput = document.getElementById('confirmPassword');
    if (confirmPasswordInput) {
        confirmPasswordInput.addEventListener('input', checkPasswordMatch);
    }
}

function checkPasswordMatch() {
    const password = document.getElementById('registerPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    const matchError = document.getElementById('passwordMatchError');
    
    if (!password || !confirmPassword) return true;
    
    if (confirmPassword.value === '') {
        confirmPassword.classList.remove('is-valid', 'is-invalid');
        return true;
    }
    
    if (password.value === confirmPassword.value && password.value !== '') {
        confirmPassword.classList.remove('is-invalid');
        confirmPassword.classList.add('is-valid');
        if (matchError) matchError.style.display = 'none';
        return true;
    } else {
        confirmPassword.classList.remove('is-valid');
        confirmPassword.classList.add('is-invalid');
        if (matchError) matchError.style.display = 'block';
        return false;
    }
}

function validatePasswordMatch() {
    return checkPasswordMatch();
}

// Toggle password visibility
function togglePassword(inputId, button) {
    const input = document.getElementById(inputId);
    const icon = button.querySelector('i');
    
    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
        button.setAttribute('aria-label', 'Hide password');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
        button.setAttribute('aria-label', 'Show password');
    }
}

// Form animations
function initializeFormAnimations() {
    // Add entrance animation to form elements
    const formElements = document.querySelectorAll('.form-group, .btn, .alert');
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, {
        threshold: 0.1
    });
    
    formElements.forEach((el, index) => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = `opacity 0.6s ease ${index * 0.1}s, transform 0.6s ease ${index * 0.1}s`;
        observer.observe(el);
    });
}

// Social login initialization
function initializeSocialLogin() {
    const googleBtns = document.querySelectorAll('.btn-google');
    const facebookBtns = document.querySelectorAll('.btn-facebook');
    
    googleBtns.forEach(btn => {
        btn.addEventListener('click', loginWithGoogle);
    });
    
    facebookBtns.forEach(btn => {
        btn.addEventListener('click', loginWithFacebook);
    });
}

// Social login handlers
function loginWithGoogle() {
    console.log('Google login clicked');
    showMessage('Redirecting to Google...', 'info');
    
    // Simulate OAuth redirect
    setTimeout(() => {
        // In production, implement actual Google OAuth
        // window.location.href = 'https://accounts.google.com/oauth/authorize?...';
        showMessage('Google login feature will be implemented soon!', 'warning');
    }, 1000);
}

function loginWithFacebook() {
    console.log('Facebook login clicked');
    showMessage('Redirecting to Facebook...', 'info');
    
    // Simulate OAuth redirect
    setTimeout(() => {
        // In production, implement actual Facebook OAuth
        // window.location.href = 'https://www.facebook.com/v12.0/dialog/oauth?...';
        showMessage('Facebook login feature will be implemented soon!', 'warning');
    }, 1000);
}

// Form switching functionality
function initializeFormSwitching() {
    const switchLinks = document.querySelectorAll('[data-switch-form]');
    switchLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            const targetForm = this.getAttribute('data-switch-form');
            switchForm(targetForm);
        });
    });
}

function switchForm(targetFormId) {
    const forms = document.querySelectorAll('.auth-form');
    forms.forEach(form => {
        form.style.display = 'none';
        form.classList.remove('active');
    });
    
    const targetForm = document.getElementById(targetFormId);
    if (targetForm) {
        targetForm.style.display = 'block';
        targetForm.classList.add('active');
        
        // Focus first input
        const firstInput = targetForm.querySelector('input:not([type="hidden"])');
        if (firstInput) {
            setTimeout(() => firstInput.focus(), 100);
        }
        
        // Update page title
        const titles = {
            'loginForm': 'Login - FitZone Gym',
            'registerForm': 'Register - FitZone Gym',
            'forgotPasswordForm': 'Reset Password - FitZone Gym'
        };
        if (titles[targetFormId]) {
            document.title = titles[targetFormId];
        }
    }
}

// Remember me functionality
function initializeRememberMe() {
    const rememberCheckbox = document.getElementById('rememberMe');
    const emailInput = document.querySelector('#loginForm input[type="email"]');
    
    if (rememberCheckbox && emailInput) {
        // Load saved email on page load
        const savedEmail = getCookie('rememberedEmail');
        if (savedEmail) {
            emailInput.value = savedEmail;
            rememberCheckbox.checked = true;
        }
        
        // Save/remove email based on checkbox
        rememberCheckbox.addEventListener('change', function() {
            if (this.checked && emailInput.value) {
                setCookie('rememberedEmail', emailInput.value, 30);
            } else {
                deleteCookie('rememberedEmail');
            }
        });
        
        // Update saved email when input changes
        emailInput.addEventListener('change', function() {
            if (rememberCheckbox.checked) {
                setCookie('rememberedEmail', this.value, 30);
            }
        });
    }
}

// Forgot password functionality
function initializeForgotPassword() {
    const forgotForm = document.getElementById('forgotPasswordForm');
    if (forgotForm) {
        forgotForm.addEventListener('submit', function(e) {
            e.preventDefault();
            handleForgotPassword();
        });
    }
}

function handleForgotPassword() {
    const emailInput = document.querySelector('#forgotPasswordForm input[type="email"]');
    if (!emailInput || !validateEmail(emailInput)) {
        showMessage('Please enter a valid email address.', 'danger');
        return;
    }
    
    // Simulate sending reset email
    showMessage('Sending reset email...', 'info');
    
    setTimeout(() => {
        showMessage('Password reset email sent! Please check your inbox.', 'success');
        switchForm('loginForm');
    }, 2000);
}

// Account locking after failed attempts
function initializeAccountLocking() {
    // Track failed login attempts
    let failedAttempts = parseInt(sessionStorage.getItem('failedAttempts') || '0');
    let lockoutTime = parseInt(sessionStorage.getItem('lockoutTime') || '0');
    
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        // Check if account is locked
        if (lockoutTime > Date.now()) {
            const remainingTime = Math.ceil((lockoutTime - Date.now()) / 1000 / 60);
            showMessage(`Account temporarily locked. Try again in ${remainingTime} minutes.`, 'danger');
            disableLoginForm(true);
        }
        
        loginForm.addEventListener('submit', function(e) {
            if (lockoutTime > Date.now()) {
                e.preventDefault();
                e.stopPropagation();
                return false;
            }
        });
    }
}

function handleLoginFailure() {
    let failedAttempts = parseInt(sessionStorage.getItem('failedAttempts') || '0') + 1;
    sessionStorage.setItem('failedAttempts', failedAttempts.toString());
    
    if (failedAttempts >= 5) {
        // Lock account for 15 minutes
        const lockoutTime = Date.now() + (15 * 60 * 1000);
        sessionStorage.setItem('lockoutTime', lockoutTime.toString());
        showMessage('Too many failed attempts. Account locked for 15 minutes.', 'danger');
        disableLoginForm(true);
    } else {
        const remaining = 5 - failedAttempts;
        showMessage(`Invalid credentials. ${remaining} attempts remaining.`, 'danger');
    }
}

function handleLoginSuccess() {
    sessionStorage.removeItem('failedAttempts');
    sessionStorage.removeItem('lockoutTime');
    disableLoginForm(false);
}

function disableLoginForm(disable) {
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        const inputs = loginForm.querySelectorAll('input, button');
        inputs.forEach(input => {
            input.disabled = disable;
        });
    }
}

// Form persistence (save form data temporarily)
function initializeFormPersistence() {
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        const inputs = form.querySelectorAll('input:not([type="password"])');
        
        // Load saved data
        inputs.forEach(input => {
            if (input.name) {
                const savedValue = sessionStorage.getItem(`form_${form.id}_${input.name}`);
                if (savedValue && input.type !== 'email') { // Don't auto-fill email for security
                    input.value = savedValue;
                }
            }
        });
        
        // Save data on input
        inputs.forEach(input => {
            if (input.name && input.type !== 'password') {
                input.addEventListener('input', debounce(function() {
                    sessionStorage.setItem(`form_${form.id}_${input.name}`, this.value);
                }, 1000));
            }
        });
        
        // Clear saved data on successful submission
        form.addEventListener('submit', function() {
            if (this.checkValidity()) {
                inputs.forEach(input => {
                    if (input.name) {
                        sessionStorage.removeItem(`form_${this.id}_${input.name}`);
                    }
                });
            }
        });
    });
}

// Utility function to show messages
function showMessage(message, type = 'info') {
    // Remove existing alerts
    const existingAlerts = document.querySelectorAll('.alert.auto-dismiss');
    existingAlerts.forEach(alert => alert.remove());
    
    const alertDiv = document.createElement('div');
    alertDiv.className = `alert alert-${type} alert-dismissible fade show auto-dismiss`;
    
    const iconMap = {
        'success': 'fa-check-circle',
        'danger': 'fa-exclamation-triangle',
        'warning': 'fa-exclamation-circle',
        'info': 'fa-info-circle'
    };
    
    alertDiv.innerHTML = `
        <i class="fas ${iconMap[type] || 'fa-info-circle'} me-2"></i>
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    `;
    
    const container = document.querySelector('.form-container') || document.body;
    container.insertBefore(alertDiv, container.firstChild);
    
    // Auto-hide after 5 seconds
    setTimeout(() => {
        if (alertDiv.parentNode) {
            alertDiv.classList.remove('show');
            setTimeout(() => alertDiv.remove(), 150);
        }
    }, 5000);
}

// Handle form submission with loading states
function handleFormSubmission(form) {
    const submitBtn = form.querySelector('button[type="submit"]');
    const originalText = submitBtn.innerHTML;
    
    // Add loading state
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Processing...';
    submitBtn.disabled = true;
    
    // Simulate API call
    setTimeout(() => {
        // Simulate different responses based on form type
        if (form.id === 'loginForm') {
            // Simulate login validation
            const email = form.querySelector('input[type="email"]').value;
            const password = form.querySelector('input[type="password"]').value;
            
            // Simple validation for demo
            if (email === 'demo@fitzone.com' && password === 'Demo123!') {
                handleLoginSuccess();
                showMessage('Login successful! Redirecting...', 'success');
                setTimeout(() => {
                    window.location.href = '/dashboard.html';
                }, 1500);
            } else {
                handleLoginFailure();
            }
        } else if (form.id === 'registerForm') {
            showMessage('Registration successful! Please check your email to verify your account.', 'success');
            setTimeout(() => {
                switchForm('loginForm');
            }, 2000);
        }
        
        // Reset button state
        submitBtn.innerHTML = originalText;
        submitBtn.disabled = false;
    }, 2000);
}

// Age validation for registration
function validateAge() {
    const dobInput = document.querySelector('input[name="dateOfBirth"]');
    if (!dobInput) return true;
    
    const dob = new Date(dobInput.value);
    const today = new Date();
    let age = today.getFullYear() - dob.getFullYear();
    const monthDiff = today.getMonth() - dob.getMonth();
    
    if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < dob.getDate())) {
        age--;
    }
    
    if (dob > today) {
        dobInput.classList.add('is-invalid');
        const feedback = dobInput.parentNode.querySelector('.invalid-feedback');
        if (feedback) {
            feedback.textContent = 'Date of birth cannot be in the future.';
        }
        return false;
    } else if (age < 16) {
        dobInput.classList.add('is-invalid');
        const feedback = dobInput.parentNode.querySelector('.invalid-feedback');
        if (feedback) {
            feedback.textContent = 'You must be at least 16 years old to register.';
        }
        return false;
    } else if (age > 100) {
        dobInput.classList.add('is-invalid');
        const feedback = dobInput.parentNode.querySelector('.invalid-feedback');
        if (feedback) {
            feedback.textContent = 'Please enter a valid date of birth.';
        }
        return false;
    } else {
        dobInput.classList.remove('is-invalid');
        dobInput.classList.add('is-valid');
        return true;
    }
}

// Utility functions
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func.apply(this, args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

function setCookie(name, value, days) {
    const expires = new Date();
    expires.setTime(expires.getTime() + (days * 24 * 60 * 60 * 1000));
    document.cookie = `${name}=${value};expires=${expires.toUTCString()};path=/;SameSite=Strict`;
}

function getCookie(name) {
    const nameEQ = name + "=";
    const ca = document.cookie.split(';');
    for (let i = 0; i < ca.length; i++) {
        let c = ca[i];
        while (c.charAt(0) === ' ') c = c.substring(1, c.length);
        if (c.indexOf(nameEQ) === 0) return c.substring(nameEQ.length, c.length);
    }
    return null;
}

function deleteCookie(name) {
    document.cookie = `${name}=;expires=Thu, 01 Jan 1970 00:00:00 UTC;path=/;`;
}

// Keyboard navigation and accessibility
document.addEventListener('keydown', function(e) {
    // ESC key to close alerts
    if (e.key === 'Escape') {
        const alerts = document.querySelectorAll('.alert.show');
        alerts.forEach(alert => {
            const closeBtn = alert.querySelector('.btn-close');
            if (closeBtn) closeBtn.click();
        });
    }
    
    // Enter key on social login buttons
    if (e.key === 'Enter' && (e.target.classList.contains('btn-google') || e.target.classList.contains('btn-facebook'))) {
        e.target.click();
    }
});

// Add event listeners for social login buttons and additional functionality
document.addEventListener('DOMContentLoaded', function() {
    // Age validation for date of birth input
    const dobInput = document.querySelector('input[name="dateOfBirth"]');
    if (dobInput) {
        dobInput.addEventListener('change', validateAge);
        // Set max date to today
        dobInput.max = new Date().toISOString().split('T')[0];
    }
    
    // Auto-format phone inputs
    const phoneInputs = document.querySelectorAll('input[type="tel"]');
    phoneInputs.forEach(input => {
        input.addEventListener('input', function() {
            let value = this.value.replace(/\D/g, '');
            if (value.length >= 6) {
                value = value.replace(/(\d{3})(\d{3})(\d{4})/, '($1) $2-$3');
            } else if (value.length >= 3) {
                value = value.replace(/(\d{3})(\d{3})/, '($1) $2');
            }
            this.value = value;
        });
    });
    
    // Initialize tooltips if Bootstrap is available
    if (typeof bootstrap !== 'undefined') {
        const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
        tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl);
        });
    }
    
    // Add loading overlay functionality
    const loadingOverlay = document.createElement('div');
    loadingOverlay.id = 'loadingOverlay';
    loadingOverlay.className = 'loading-overlay';
    loadingOverlay.innerHTML = `
        <div class="loading-spinner">
            <i class="fas fa-spinner fa-spin fa-3x"></i>
            <p>Processing...</p>
        </div>
    `;
    loadingOverlay.style.display = 'none';
    document.body.appendChild(loadingOverlay);
});

// Export functions for potential use in other scripts
window.FitZoneAuth = {
    togglePassword: togglePassword,
    switchForm: switchForm,
    showMessage: showMessage,
    validateEmail: validateEmail,
    validatePhone: validatePhone,
    validateAge: validateAge
};