<%-- 
    Document   : cart
    Created on : 29 Mar 2026, 1:58:34 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>Shopping Cart</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .total { font-size: 1.2em; font-weight: bold; margin-top: 20px; }
        .actions { margin-top: 20px; }
        .alert { padding: 12px 15px; margin: 15px 0; border: 1px solid #ddd; border-radius: 4px; background-color: #f5f5f5; color: #000; font-size: 14px; }
        .quantity-input { width: 60px; padding: 5px; text-align: center; }
        button { padding: 5px 10px; cursor: pointer; }
    </style>
</head>
<body>

<%
    String cartMessage = (String) session.getAttribute("cartMessage");
    if (cartMessage != null) {
%>
    <div class="alert">${cartMessage}</div>
<%
        session.removeAttribute("cartMessage");
    }
%>

<h1>Your Cart</h1>
<a href="${pageContext.request.contextPath}/home">Continue Shopping</a> |
<c:if test="${not empty loggedInUser}">
    Welcome, ${loggedInUser.username} (<a href="${pageContext.request.contextPath}/logout">Logout</a>)
</c:if>

<table>
    <thead>
        <tr>
            <th>Product</th>
            <th>Quantity</th>
            <th>Price</th>
            <th>Subtotal</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${cart.items}" var="item">
            <tr>
                <td>${item.product.name}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/cart" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="productId" value="${item.product.id}">
                        <input type="number" name="quantity" value="${item.quantity}" min="1" class="quantity-input">
                        <button type="submit">Update</button>
                    </form>
                </td>
                <td>RM${item.product.price}</td>
                <td>RM${item.subtotal}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/cart" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="productId" value="${item.product.id}">
                        <button type="submit">Remove</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

<div class="total">
    Total: RM${cart.total}
</div>

<div class="actions">
    <c:if test="${not empty cart.items}">
        <a href="${pageContext.request.contextPath}/checkout">Proceed to Checkout</a>
    </c:if>
</div>
</body>
</html>