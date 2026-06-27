<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- 【关键1】所有 Java 逻辑必须写在页面输出之前 --%>
<%
    request.setCharacterEncoding("UTF-8");
    // 获取表单数据
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String email = request.getParameter("email");

    // 错误信息变量
    String usernameError = null;
    String passwordError = null;
    String emailError = null;
    boolean isPass = true;

    // 只有提交表单才执行验证
    if (username != null && password != null && email != null) {
        // 1. 用户名验证：5-10位字母数字
        if (!username.matches("^[a-zA-Z0-9]{5,10}$")) {
            usernameError = "用户名必须是5-10位字母/数字";
            isPass = false;
        }

        // 2. 密码验证：6-12位，必须包含字母和数字
        if (!password.matches("^(?=.*[a-zA-Z])(?=.*\\d).{6,12}$")) {
            passwordError = "密码必须6-12位，且包含字母和数字";
            isPass = false;
        }

        // 3. 邮箱验证
        if (!email.matches("^[a-zA-Z0-9_.-]+@[a-zA-Z0-9-]+(\\.[a-zA-Z0-9-]+)*\\.[a-zA-Z0-9]{2,6}$")) {
            emailError = "邮箱格式不正确";
            isPass = false;
        }

        // 【关键2】验证通过，设置缓存并跳转
        if (isPass) {
            // 设置缓存控制
            response.setHeader("Cache-Control", "no-cache");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);

            // 【关键3】用绝对路径跳转，确保路径正确
            response.sendRedirect(request.getContextPath() + "/welcome.jsp");
            // 结束当前页面执行，防止后续输出内容导致异常
            return;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户注册</title>
<style>
    .error { color: red; }
    form { width: 400px; margin: 50px auto; font-size: 18px; }
    div { margin: 15px 0; }
    input { padding: 5px; font-size: 16px; }
</style>
</head>
<body>
    <h2 style="text-align: center;">用户注册</h2>
    <form action="register.jsp" method="post">
        <div>
            用户名：
            <input type="text" name="username"
                   value="<%= username == null ? "" : username %>">
            <span class="error"><%= usernameError == null ? "" : usernameError %></span>
        </div>
        <div>
            密&nbsp;&nbsp;&nbsp;码：
            <input type="password" name="password">
            <span class="error"><%= passwordError == null ? "" : passwordError %></span>
        </div>
        <div>
            邮&nbsp;&nbsp;&nbsp;箱：
            <input type="text" name="email"
                   value="<%= email == null ? "" : email %>">
            <span class="error"><%= emailError == null ? "" : emailError %></span>
        </div>
        <div>
            <input type="submit" value="注册">
        </div>
    </form>
</body>
</html>