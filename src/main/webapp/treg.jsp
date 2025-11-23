<%@ page import="com.net.DAO.TrainerDAO" %>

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
 
int s = TrainerDAO.Register(obj);
if (s>0)
	//out.println("Sucess");
    out.print("<script> alert ('User Registration Success...'); window.open('index.jsp','_self'); </script>");
else 
	//out.println("FAil");
	out.print("<script> alert ('User Registration Fail...'); window.open('TrainerRegister.jsp','_self'); </script>");
%>

</body>
</html>