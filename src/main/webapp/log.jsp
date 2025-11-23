<%@ page import ="com.net.DAO.UserDAO" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
</head>
<body>

<jsp:useBean id="obj" class="com.net.bean.UserBean"></jsp:useBean>
<jsp:setProperty property="*" name="obj"/>

<%
   // Add debug output
   System.out.println("Login attempt - Email: " + obj.getEmail());
   
   int status = UserDAO.Login(obj);
   System.out.println("Login status: " + status);

if (status == 1) {
    // Add debug output
    System.out.println("Login successful - Setting session attributes");
    System.out.println("Name: " + obj.getName());
    System.out.println("Email: " + obj.getEmail());
    
    session.setAttribute("name", obj.getName());
    session.setAttribute("email", obj.getEmail());
    response.sendRedirect("DashBoard/UserDash.jsp");
} else {
    // Add debug output
    System.out.println("Login failed");
    request.setAttribute("errorMessage", "Invalid email or password");
    request.getRequestDispatcher("login.jsp").forward(request, response);
}
%>

</body>
</html>