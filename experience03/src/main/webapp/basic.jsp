<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Calendar" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
<%!
String welcomeMessage="WELCOME TO THE JUNGLE";
public String getCurrentTime(){
SimpleDateFormat sdf =new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
return sdf.format(new Date());
}
%>
<%
Calendar calendar =Calendar.getInstance();
int hour=calendar.get(Calendar.HOUR_OF_DAY);
String timeGreeting="";
if(hour>=6&&hour<12){
timeGreeting="上午好";
}else if(hour>=12&&hour<18){
timeGreeting="下午好";
}else{
timeGreeting="晚上好";
}
%>
<h1><%= welcomeMessage %></h1>
<h3>当前时间：<%= getCurrentTime() %></h3>
<h3>问候：<%= timeGreeting %></h3>
</body>
</html>