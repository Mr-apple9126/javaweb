<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>登录页面</title>
</head>
<body>
    <div style="width:300px;margin:0 auto;">
        <h3>用户登录</h3>
        <!-- 登录表单 -->
        <form action="main.jsp" method="post">
            <div>
                <label>用户名:</label>
                <input type="text" name="username" required><br><br>
            </div>
            <div>
                <label>密&nbsp;&nbsp;&nbsp;码：</label>
                <input type="password" name="password" required><br><br>
            </div>
            <button type="submit" style="padding:5px 15px;">登录</button>
        </form>
    </div>

<%-- Java 逻辑：获取参数并验证 --%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if(username != null && password != null){
        if("admin".equals(username) && "123456".equals(password)){
%>
        <!-- 登录成功跳转 -->
        <jsp:forward page="welcome.jsp"/>
<%
        } else {
            out.print("<p style='color:red; text-align:center;'>用户名或密码错误！</p>");
        }
    }
%>
</body>
</html>