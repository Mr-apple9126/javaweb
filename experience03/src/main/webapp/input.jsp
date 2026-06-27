<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>学生信息</title>
</head>
<body>
<h2>学生信息表单</h2>
<form action="process.jsp" method="post">
学生姓名:
<input type="text" name="sname"><br><br>
性别:
<input type="radio" name="gender" value="男">男
<input type="radio" name="gender" value="女">女<br><br>
爱好:
<input type="checkbox" name="hobby" value="游泳">游泳
<input type="checkbox" name="hobby" value="看书">看书
<input type="checkbox" name="hobby" value="打篮球">打篮球
<input type="checkbox" name="hobby" value="踢足球">踢足球<br><br>
<input type="submit" value="提交信息">
</form>
</body>
</html>