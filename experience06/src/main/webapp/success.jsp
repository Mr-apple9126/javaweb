<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<body>
<h2>登录成功！</h2>
欢迎：<%= session.getAttribute("loginUser") %>
</body>
</html>