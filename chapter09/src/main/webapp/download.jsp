<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.File" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>多文件下载</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #e8f5e9;
        }
        a {
            color: #4CAF50;
            text-decoration: none;
            font-weight: bold;
        }
        a:hover {
            color: #45a049;
            text-decoration: underline;
        }
        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
        }
        .file-size {
            text-align: right;
        }
        .file-time {
            text-align: center;
        }
    </style>
</head>
<body>
    <h2>多文件下载</h2>
    <table>
        <thead>
            <tr>
                <th>文件名</th>
                <th>文件大小</th>
                <th>最后修改时间</th>
            </tr>
        </thead>
        <tbody>
            <%
                String downloadPath = getServletContext().getRealPath("/") + "downloads";
                File downloadDir = new File(downloadPath);
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

                if (downloadDir.exists() && downloadDir.isDirectory()) {
                    File[] files = downloadDir.listFiles();
                    if (files != null && files.length > 0) {
                        for (File file : files) {
                            if (file.isFile()) {
                                long fileSize = file.length();
                                String fileSizeStr;
                                if (fileSize < 1024) {
                                    fileSizeStr = fileSize + " B";
                                } else if (fileSize < 1024 * 1024) {
                                    fileSizeStr = String.format("%.2f KB", fileSize / 1024.0);
                                } else {
                                    fileSizeStr = String.format("%.2f MB", fileSize / (1024.0 * 1024.0));
                                }
                                String lastModified = sdf.format(file.lastModified());
            %>
            <tr>
                <td><a href="DownloadServlet?filename=<%= java.net.URLEncoder.encode(file.getName(), "UTF-8") %>"><%= file.getName() %></a></td>
                <td class="file-size"><%= fileSizeStr %></td>
                <td class="file-time"><%= lastModified %></td>
            </tr>
            <%
                            }
                        }
                    } else {
            %>
            <tr>
                <td colspan="3" style="text-align: center;">下载目录中没有文件</td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="3" style="text-align: center;">下载目录不存在</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</body>
</html>