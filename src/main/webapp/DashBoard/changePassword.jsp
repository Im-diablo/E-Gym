<%@ page import="com.net.DAO.UserDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
</head>
<body>
<%
    String email = (String) session.getAttribute("email");
    
    if (email == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    String currentPassword = request.getParameter("currentPassword");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");
    
    if (!newPassword.equals(confirmPassword)) {
        request.setAttribute("errorMessage", "New passwords do not match.");
        request.getRequestDispatcher("Settings.jsp").forward(request, response);
        return;
    }
    
    int status = UserDAO.updatePassword(email, newPassword);
    
    if (status > 0) {
        request.setAttribute("successMessage", "Password updated successfully!");
        request.getRequestDispatcher("Settings.jsp").forward(request, response);
    } else {
        request.setAttribute("errorMessage", "Failed to update password.");
        request.getRequestDispatcher("Settings.jsp").forward(request, response);
    }
%>
</body>
</html>
