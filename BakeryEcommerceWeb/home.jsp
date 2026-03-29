<%-- 
    Document   : home
    Created on : 29 Mar 2026, 1:58:10 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Bakery Ecommerce - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .product-table { width: 100%; border-collapse: collapse; }
        .product-table th, .product-table td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        .product-table th { background-color: #f2f2f2; }
        .cart-link { float: right; margin: 10px; }
        .category-buttons button, .search-form button { margin: 5px; padding: 5px 10px; }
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
        .alert-success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert-danger { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .product-image { width: 50px; height: 50px; object-fit: cover; }
    </style>
</head>
<body>

<%-- Add to Cart Alert --%>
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

<div class="cart-link">
    <a href="${pageContext.request.contextPath}/cart">View Cart</a> |
    <c:if test="${not empty loggedInUser}">
        Welcome, ${loggedInUser.username} (<a href="${pageContext.request.contextPath}/logout">Logout</a>)
    </c:if>
</div>

<h1>Bakery Products</h1>

<div class="search-form">
    <form action="${pageContext.request.contextPath}/home" method="post">
        <input type="text" name="search" placeholder="Search product name" value="${searchText}">
        <button type="submit">Search</button>
    </form>
</div>

<div class="category-buttons">
    <form action="${pageContext.request.contextPath}/home" method="post" style="display:inline;">
        <input type="hidden" name="category" value="bread">
        <button type="submit">Bread</button>
    </form>
    <form action="${pageContext.request.contextPath}/home" method="post" style="display:inline;">
        <input type="hidden" name="category" value="pastry">
        <button type="submit">Pastry</button>
    </form>
    <form action="${pageContext.request.contextPath}/home" method="post" style="display:inline;">
        <input type="hidden" name="category" value="cake">
        <button type="submit">Cake</button>
    </form>
    <form action="${pageContext.request.contextPath}/home" method="post" style="display:inline;">
        <input type="hidden" name="category" value="all">
        <button type="submit">All</button>
    </form>
</div>

<table class="product-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Image</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${products}" var="p">
            <tr>
                <td>${p.id}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/productDetail?id=${p.id}">
                        <img src="${pageContext.request.contextPath}/images/${p.imageUrl}"
                             alt="${p.name}" class="product-image">
                    </a>
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/productDetail?id=${p.id}">${p.name}</a>
                </td>
                <td>${p.category}</td>
                <td>RM${p.price}</td>
                <td>${p.stock}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/addToCart" method="post" style="display:inline;">
                        <input type="hidden" name="productId" value="${p.id}">
                        <input type="number" name="quantity" value="1" min="1" max="${p.stock}" style="width:60px;">
                        <button type="submit">Add to Cart</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>