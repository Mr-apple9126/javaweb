<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>主页</title>
</head>
<body>
<%@ include file="header.jsp" %>
<h2>用户登录</h2>
<%
String username =request.getParameter("username");
String password=request.getParameter("password");
if(username!=null&&password!=null){
if("admin".equals(username)&&"123456".equals(password)){
%>
<jsp:forward page="welcome.jsp"/>
<%
}else{
out.print("<p style='color:red'>用户密码错误!</p>");
}
}
%>
<form action="main.jsp" method="get">
用户名:<input type="text" name="username"><br><br>
密&nbsp;&nbsp;&nbsp;码:<input type="password" name="password"><br><br>
<button type="submit">登录</button>
</form>
</body>
</html>