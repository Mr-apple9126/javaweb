<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:useBean id="user" class="com.example.UserBean" scope="page"/>
<jsp:setProperty name="user" property="*"/>

<html>
<body>
<h2>用户注册</h2>

<form method="post">
    用户名：<input name="username"><br>
    密码：<input name="password" type="password"><br>
    邮箱：<input name="email"><br>
    <button type="submit">注册</button>
</form>

<%
    String username = request.getParameter("username");
    if (username != null) {
        if (!user.validate()) {
            out.print("格式错误！用户名5-10位，密码必须字母+数字6-12位");
        } else if (user.save()) {
            out.print("注册成功！<a href='login.jsp'>去登录</a>");
        } else {
            out.print("注册失败，用户名已存在");
        }
    }
%>
</body>
</html>