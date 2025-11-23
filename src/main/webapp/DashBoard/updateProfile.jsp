<%@ page import="com.net.DAO.UserDAO" %>
<%@ page import="com.net.bean.UserBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Profile</title>
</head>
<body>
<jsp:useBean id="obj" class="com.net.bean.UserBean"></jsp:useBean>
<jsp:setProperty property="*" name="obj"/>

<%
    // Get the current session user name
    String sessionUserName = (String) session.getAttribute("name");
    
    // Check if user is logged in
    if (sessionUserName == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    // Update the user profile
    int status = UserDAO.updateUser(obj);
    
    if (status > 0) {
        // Update the session name if it was changed
        if (!sessionUserName.equals(obj.getName())) {
            session.setAttribute("name", obj.getName());
        }
        
        // Redirect back to profile page with success message
        request.setAttribute("successMessage", "Profile updated successfully!");
        request.getRequestDispatcher("Profile.jsp").forward(request, response);
    } else {
        // Redirect back to profile page with error message
        request.setAttribute("errorMessage", "Failed to update profile. Please try again.");
        request.getRequestDispatcher("Profile.jsp").forward(request, response);
    }
%>
</body>
</html>