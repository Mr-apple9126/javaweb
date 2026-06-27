<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.io.*" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="javax.servlet.http.Cookie" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>学习资源下载</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .resource-list {
            list-style: none;
            padding: 0;
        }
        .resource-item {
            background: #f8f9fa;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .resource-name {
            font-size: 16px;
            font-weight: bold;
            color: #2c3e50;
        }
        .download-count {
            color: #7f8c8d;
            font-size: 14px;
            margin-right: 20px;
        }
        .download-link {
            display: inline-block;
            padding: 8px 16px;
            background: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            transition: background 0.3s;
        }
        .download-link:hover {
            background: #2980b9;
        }
        .download-link:visited {
            background: #9b59b6;
        }
        .downloaded {
            background: #95a5a6;
            cursor: not-allowed;
        }
        .downloaded:hover {
            background: #95a5a6;
        }
    </style>
</head>
<body>
    <h1>学习资源下载中心</h1>
    
    <%
        String action = request.getParameter("action");
        String fileName = request.getParameter("fileName");
        
        if ("download".equals(action) && fileName != null && !fileName.isEmpty()) {
            String downloadsPath = application.getRealPath("/downloads");
            File file = new File(downloadsPath, fileName);
            
            if (file.exists()) {
                boolean hasDownloaded = false;
                Cookie[] cookies = request.getCookies();
                
                if (cookies != null) {
                    for (Cookie cookie : cookies) {
                        if ("downloaded_files".equals(cookie.getName())) {
                            String downloadedFiles = cookie.getValue();
                            if (downloadedFiles.contains(fileName)) {
                                hasDownloaded = true;
                                break;
                            }
                        }
                    }
                }
                
                if (!hasDownloaded) {
                    Integer count = (Integer) application.getAttribute("download_count_" + fileName);
                    if (count == null) {
                        count = 0;
                    }
                    application.setAttribute("download_count_" + fileName, count + 1);
                    
                    String downloadedFiles = "";
                    if (cookies != null) {
                        for (Cookie cookie : cookies) {
                            if ("downloaded_files".equals(cookie.getName())) {
                                downloadedFiles = cookie.getValue();
                                break;
                            }
                        }
                    }
                    if (!downloadedFiles.isEmpty()) {
                        downloadedFiles += ",";
                    }
                    downloadedFiles += fileName;
                    
                    Cookie downloadCookie = new Cookie("downloaded_files", downloadedFiles);
                    downloadCookie.setMaxAge(365 * 24 * 60 * 60);
                    downloadCookie.setPath("/");
                    response.addCookie(downloadCookie);
                }
                
                response.setContentType("application/octet-stream");
                response.setHeader("Content-Disposition", "attachment; filename=\"" + URLEncoder.encode(fileName, "UTF-8") + "\"");
                
                try (InputStream is = new FileInputStream(file);
                     OutputStream os = response.getOutputStream()) {
                    byte[] buffer = new byte[1024];
                    int bytesRead;
                    while ((bytesRead = is.read(buffer)) != -1) {
                        os.write(buffer, 0, bytesRead);
                    }
                    os.flush();
                } catch (IOException e) {
                    e.printStackTrace();
                }
                return;
            } else {
                out.println("<p>文件不存在！</p>");
            }
        }
    %>
    
    <ul class="resource-list">
        <%
            String[] resourceFiles = {"Java学习指南.pdf", "Python入门教程.pdf", "JavaScript高级编程.pdf"};
            
            for (String resource : resourceFiles) {
                Integer count = (Integer) application.getAttribute("download_count_" + resource);
                if (count == null) {
                    count = 0;
                }
                
                boolean hasDownloaded = false;
                Cookie[] cookies = request.getCookies();
                if (cookies != null) {
                    for (Cookie cookie : cookies) {
                        if ("downloaded_files".equals(cookie.getName())) {
                            if (cookie.getValue().contains(resource)) {
                                hasDownloaded = true;
                                break;
                            }
                        }
                    }
                }
        %>
        <li class="resource-item">
            <span class="resource-name"><%= resource %></span>
            <div>
                <span class="download-count">下载次数：<%= count %></span>
                <a href="download.jsp?action=download&fileName=<%= URLEncoder.encode(resource, "UTF-8") %>" 
                   class="download-link <%= hasDownloaded ? "downloaded" : "" %>"
                   <%= hasDownloaded ? "title='您已下载过此文件'" : "" %>>
                    <%= hasDownloaded ? "已下载" : "下载" %>
                </a>
            </div>
        </li>
        <%
            }
        %>
    </ul>
</body>
</html>