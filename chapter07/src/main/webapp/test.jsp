<!DOCTYPE html>
<html lang="en">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<head>
    <meta charset="UTF-8">
    <title>Title</title>
</head>
<body>
<c:out value="${param.username}" default="unknow"/><br/>
<c:out value="${param.username}">
</c:out>
</body>
</html>