<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>get</title>
    <script src="https://code.jquery.com/jquery-3.6.0.js"></script>
</head>
<body>
<button id="btn">加载数据</button>
<div id="box"></div>

<script>
    $('#btn').click(function() {
        $.get("${pageContext.request.contextPath}/target.jsp", function(data){
            $('#box').html(data);
        }, 'html');
    });
</script>
</body>
</html>