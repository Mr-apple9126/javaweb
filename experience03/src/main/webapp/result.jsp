<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>学生信息展示</title>
</head>
<body>
<%
String sname=(String)request.getAttribute("sname");
String gender=(String)request.getAttribute("gender");
String []hobby=(String[])request.getAttribute("hobby");
%>
<p>学生姓名：<%= sname %></p>
    <p>性别：<%= gender %></p>
    <p>爱好：
        <%
            if(hobby != null && hobby.length > 0){
                for(String h : hobby){
                    out.print(h + "&nbsp;&nbsp;");
                }
            } else {
                out.print("未选择爱好");
            }
        %>
    </p>
</body>
</html>