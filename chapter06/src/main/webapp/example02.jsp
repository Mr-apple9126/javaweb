<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<%!
public int print(){
int a=1,b=2;
return a+b;
}
%>
<body>
<br />
<%
out.println(print());
%>
</body>
</html>