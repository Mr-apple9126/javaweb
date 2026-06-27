<%@ page language="java" contentType="text/html; charset=utf-8"%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
用户名:<%=request.getAttribute("username")%><br />
密码: <%=request.getAttribute("password")%><br/>
<hr/>
使用EL:<br/>
用户名:${username}<br/>
密码:${password}<br/>
</body>
</html>