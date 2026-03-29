<%-- 
    Document   : productDetail
    Created on : 29 Mar 2026, 8:12:19 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>${product.name} - Product Detail</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .product-detail { max-width: 600px; margin: auto; border: 1px solid #ddd; padding: 20px; }
        .product-image { text-align: center; }
        .product-image img { max-width: 300px; max-height: 300px; }
        .product-info { margin-top: 20px; }
        .product-info label { font-weight: bold; }
        .quantity-input { width: 60px; padding: 5px; }
        .total-price { font-size: 1.2em; font-weight: bold; margin-top: 10px; }
        button { padding: 8px 16px; background-color: #4CAF50; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .back-link { display: inline-block; margin-top: 20px; }
        .alert {
            padding: 12px 15px;
            margin: 15px 0;
            border: 1px solid #ddd;
            border-radius: 4px;
            background-color: #f5f5f5;
            color: #000;
            font-size: 14px;
            box-shadow: 0 1px 2px rgba(0,0,0,0.05);
        }
    </style>
    <script>
        function updateTotal() {
            const price = parseFloat(document.getElementById("price").innerText.replace('RM', ''));
            const quantity = parseInt(document.getElementById("quantity").value);
            const total = price * quantity;
            document.getElementById("total").innerText = "RM" + total.toFixed(2);
        }
    </script>
</head>

<%
    String orderSuccess = (String) session.getAttribute("orderSuccess");
    String orderError = (String) session.getAttribute("orderError");
    String cartMessage = (String) session.getAttribute("cartMessage");

    if (orderSuccess != null) {
%>
    <div class="alert">${orderSuccess}</div>
<%
        session.removeAttribute("orderSuccess");
    }
    if (orderError != null) {
%>
    <div class="alert">${orderError}</div>
<%
        session.removeAttribute("orderError");
    }
    if (cartMessage != null) {
%>
    <div class="alert">${cartMessage}</div>
<%
        session.removeAttribute("cartMessage");
    }
%>

<body>
<div class="product-detail">
    <div class="product-image">
        <img src="${pageContext.request.contextPath}/images/${product.imageUrl}" alt="${product.name}">
    </div>
    <div class="product-info">
        <p><label>Name:</label> ${product.name}</p>
        <p><label>Category:</label> ${product.category}</p>
        <p><label>Price:</label> RM<span id="price">${product.price}</span></p>
        <p><label>Stock:</label> ${product.stock}</p>

        <form action="${pageContext.request.contextPath}/addToCart" method="post">
            <input type="hidden" name="productId" value="${product.id}">
            <label>Quantity:</label>
            <input type="number" name="quantity" id="quantity" value="1" min="1" max="${product.stock}" class="quantity-input" onchange="updateTotal()" oninput="updateTotal()">
            <br><br>
            <div class="total-price">
                Total: RM<span id="total">${product.price}</span>
            </div>
            <br>
            <button type="submit">Add to Cart</button>
        </form>
    </div>
    <div class="back-link">
        <a href="${pageContext.request.contextPath}/home">← Back to Products</a>
    </div>
</div>
</body>
</html>