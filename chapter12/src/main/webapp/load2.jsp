<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>load2</title>
    <!-- 引入CDN加速的jQuery -->
    <script src="https://code.jquery.com/jquery-3.6.0.js"></script>
</head>
<body>
<button id="btn">加载数据</button>
<div id="box"></div>
<script>
    $('#btn').click(function() {
        $('#box').load('http://localhost:8080/chapter12/Load2Servlet',
        {username:'itcast',password:123});
    });
</script>
</body>

</html>