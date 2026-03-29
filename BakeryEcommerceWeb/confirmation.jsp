<%-- 
    Document   : confirmation
    Created on : 29 Mar 2026, 1:59:26 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .order-items { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .order-items th, .order-items td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        .total { font-size: 1.2em; font-weight: bold; margin-top: 20px; }
        button { margin-top: 20px; padding: 10px 20px; font-size: 1em; }
    </style>
</head>
<body>
<h1>Order Confirmation</h1>
<p>Please confirm your purchase details:</p>

<table class="order-items">
    <thead>
        <tr>
            <th>Item</th>
            <th>Quantity</th>
            <th>Subtotal</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${cart.items}" var="item">
            <tr>
                <td>${item.product.name}</td>
                <td>${item.quantity}</td>
                <td>RM${item.subtotal}</td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<p><strong>Payment method:</strong> ${paymentDetails}</p>
<p class="total">Total: RM${cart.total}</p>

<form action="${pageContext.request.contextPath}/finalizeOrder" method="post">
    <button type="submit">Pay Now</button>
    <button type="button" onclick="history.back()">Cancel</button>
</form>
</body>
</html>