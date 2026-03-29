<%-- 
    Document   : products
    Created on : 29 Mar 2026, 2:00:00 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>Admin - Product Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .form-container { margin-bottom: 20px; border: 1px solid #ccc; padding: 10px; }
        .logout-link { float: right; margin: 10px; }
    </style>
</head>
<body>
<div class="logout-link">
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>
<h1>Admin Product Management</h1>

<div class="admin-add-form">
    <h3>Add New Product</h3>
    <form action="${pageContext.request.contextPath}/admin/products" method="post">
        <input type="hidden" name="action" value="add">
        <div class="form-grid">
            <div class="form-group">
                <label>Name:</label>
                <input type="text" name="name" required>
            </div>
            <div class="form-group">
                <label>Category:</label>
                <input type="text" name="category" required>
            </div>
            <div class="form-group">
                <label>Price (RM):</label>
                <input type="number" step="0.01" name="price" required>
            </div>
            <div class="form-group">
                <label>Stock:</label>
                <input type="number" name="stock" required>
            </div>
            <div class="form-group">
                <label>Image URL:</label>
                <input type="text" name="imageUrl">
            </div>
            <div class="form-group">
                <label>Vendor ID:</label>
                <input type="number" name="vendorId" required>
            </div>
        </div>
        <button type="submit">Add Product</button>
    </form>
</div>
<style>
.admin-add-form {
        max-width: 700px;
        margin: 0 auto;
        background: white;
        padding: 20px;
        border-radius: 24px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.05);
    }
    .admin-add-form h3 {
        margin-top: 0;
        margin-bottom: 20px;
        color: #3E7B27;
    }
    .form-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
        margin-bottom: 20px;
    }
    .form-group {
        display: flex;
        flex-direction: column;
    }
    .form-group label {
        font-weight: 500;
        margin-bottom: 5px;
        color: #3E7B27;
    }
    .form-group input {
        width: 100%;
        padding: 8px 12px;
        border: 1px solid #C9E0B0;
        border-radius: 20px;
    }
    .admin-add-form button {
        display: block;
        width: 200px;
        margin: 0 auto;
        background: #5A9E4E;
        color: white;
        border: none;
        padding: 10px;
        border-radius: 30px;
        cursor: pointer;
        font-size: 16px;
        transition: background 0.2s;
    }
    .admin-add-form button:hover {
        background: #2C5E1A;
    }
    @media (max-width: 600px) {
        .form-grid {
            grid-template-columns: 1fr;
        }
    }
</style>       
<h3>Existing Products</h3>
<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Image URL</th>
            <th>Vendor ID</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${products}" var="p">
            <tr>
                <td>${p.id}</td>
                <td>${p.name}</td>
                <td>${p.category}</td>
                <td>${p.price}</td>
                <td>${p.stock}</td>
                <td>${p.imageUrl}</td>
                <td>${p.vendorId}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/admin/products" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="id" value="${p.id}">
                        <button type="submit" onclick="return confirm('Delete this product?')">Delete</button>
                    </form>
                    <button onclick="window.location.href='${pageContext.request.contextPath}/admin/editProduct?id=${p.id}'">Edit</button>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
</body>
</html>