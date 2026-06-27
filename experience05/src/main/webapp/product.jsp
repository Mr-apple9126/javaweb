<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false"%>
<html>
<head>
    <title>商品</title>
    </head>
    <body>
    <h3>显示商品信息</h3>
    <p>
    商品名称:${productName},
    商品价格:${price},
    是否促销:${onSale ? "是":"否"}
    </p>
    <p>
    <span style="text-wrap-mode: nowrap; margin-bottom: 4px; margin-left: 48px; background: rgb(255,255,255);">
    ${price*0.8}
    </span>
    </p>
    <p>
    <span style="text-wrap-mode: nowrap; margin-bottom: 4px; margin-left: 48px; background: rgb(255,255,255);">
    ${price > 200 ? "是" : "否"}
    </span>
    </p>
    </body>
    </html>