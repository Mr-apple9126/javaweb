<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Date,java.util.Calendar" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>jsp</title>
</head>
<body>
<%!
String welcomeMessage="欢迎来到jsp基础学习页面!";
public String getCurrentTime(){
return new Date().toString();
}
%>
<h2>
<%=welcomeMessage %>
</h2>
<h3>
当前系统时间:<%=getCurrentTime() %>
</h3>
<hr>
<%
Calendar calendar=Calendar.getInstance();
int hour = calendar.get(Calendar.HOUR_OF_DAY);
String greet="";
if(hour>=6&&hour<12){
greet="上午好";
}else if(hour>=12&&hour<18){
greet="下午好";
}
else{
greet="晚上好";
}
%>
<h3>
时间问候:<%=greet %>
</h3>
</body>
</html>