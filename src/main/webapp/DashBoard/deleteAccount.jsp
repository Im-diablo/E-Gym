<%@ page import="com.net.DAO.UserDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Account</title>
</head>
<body>
<%
try {
    // Get the user's email and password from the form
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    
    // Debug: Print parameters (remove in production)
    System.out.println("Delete request - Email: " + email + ", Password provided: " + (password != null && !password.isEmpty()));
    
    // Check if parameters are not null or empty
    if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
        request.setAttribute("errorMessage", "Email and password are required.");
        request.getRequestDispatcher("Settings.jsp").forward(request, response);
        return;
    }
    
    // Get session email for comparison
    String sessionEmail = (String) session.getAttribute("email");
    
    // Debug: Print session info (remove in production)
    System.out.println("Session email: " + sessionEmail);
    
    // Check if the user is logged in and email matches
    if (sessionEmail != null && sessionEmail.equals(email.trim())) {
        // Call the deleteUser method
        int status = UserDAO.deleteUser(email.trim(), password);
        
        // Debug: Print deletion result (remove in production)
        System.out.println("Deletion status: " + status);
        
        if (status > 0) {
            // Account deleted successfully
            // Invalidate the session
            session.invalidate();
            // Redirect to login page with success message
            response.sendRedirect("../login.jsp?msg=accountdeleted");
        } else if (status == 0) {
            // Failed to delete account (likely incorrect password)
            request.setAttribute("errorMessage", "Failed to delete account. Incorrect password provided.");
            request.getRequestDispatcher("Settings.jsp").forward(request, response);
        } else {
            // Error occurred during deletion
            request.setAttribute("errorMessage", "An error occurred while deleting your account. Please try again.");
            request.getRequestDispatcher("Settings.jsp").forward(request, response);
        }
    } else {
        // User not logged in or email mismatch
        System.out.println("Authentication failed - redirecting to login");
        response.sendRedirect("../login.jsp");
    }
} catch (Exception e) {
    // Log the exception
    e.printStackTrace();
    request.setAttribute("errorMessage", "An unexpected error occurred: " + e.getMessage());
    request.getRequestDispatcher("Settings.jsp").forward(request, response);
}
%>
</body>
</html>