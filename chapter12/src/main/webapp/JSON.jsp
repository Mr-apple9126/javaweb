<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>JSON</title>
    <script src="https://code.jquery.com/jquery-3.6.0.js"></script>
</head>
<body>
<button id="btn">加载数据</button>
<hr>
<table id="dataTable" border="1" cellpadding="0" cellspacing="0">
    <tr>
        <th>作者</th>
        <th>书名</th>
        <th>价格</th>
    </tr>
</table>

<script type="text/javascript">
$('#btn').click(function() {
  
    $.getJSON("JSONServlet", function(data) {
        var html = '';
        $.each(data, function(i, book) {
            html += '<tr>';
            html += '<td>' + book.author + '</td>';
            html += '<td>' + book.name + '</td>';
            html += '<td>' + book.price + '</td>';
            html += '</tr>';
        });
        $('#dataTable').append(html);
    });
});
</script>

</body>
</html>