<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
 request.setCharacterEncoding("UTF-8");
 String name=request.getParameter("sname");
  String gender=request.getParameter("gender");
   String []hobby=request.getParameterValues("hobby");
   request.setAttribute("sname",name);
   request.setAttribute("gender",gender);
   request.setAttribute("hobby",hobby);
   %>
<jsp:forward page="result.jsp" />