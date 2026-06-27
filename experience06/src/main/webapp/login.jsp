<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:useBean id="user" class="com.example.UserBean" scope="page"/>
<jsp:setProperty name="user" property="*"/>

<html>
<body>
<h2>用户登录</h2>

<form method="post">
    用户名：<input name="username"><br>
    密码：<input name="password" type="password"><br>
    <button type="submit">登录</button>
</form>

<%
    String username = request.getParameter("username");
    if (username != null) {
        if (user.loginCheck()) {
            session.setAttribute("loginUser", username);
            response.sendRedirect("success.jsp");
        } else {
            out.print("用户名或密码错误");
        }
    }
%>
</body>
</html>