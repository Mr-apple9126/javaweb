<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chapter09 - 文件上传下载</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 100px auto;
            padding: 20px;
            text-align: center;
        }
        h2 {
            color: #333;
            margin-bottom: 40px;
        }
        .menu {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        .menu a {
            display: block;
            padding: 20px 40px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 18px;
            transition: background-color 0.3s;
        }
        .menu a:hover {
            background-color: #45a049;
        }
        .menu a.download {
            background-color: #2196F3;
        }
        .menu a.download:hover {
            background-color: #1976D2;
        }
    </style>
</head>
<body>
    <h2>Chapter09 - 文件上传与下载</h2>
    <div class="menu">
        <a href="upload.jsp">单文件上传</a>
        <a href="download.jsp" class="download">多文件下载</a>
    </div>
</body>
</html>