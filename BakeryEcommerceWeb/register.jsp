<%-- 
    Document   : register
    Created on : 29 Mar 2026, 1:57:37 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Bakery Ecommerce - Register</title>
    <style>
        /* ---------- RESET & GLOBAL ---------- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', 'Poppins', sans-serif;
            background: #F8F9F0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        /* ---------- CARD STYLES ---------- */
        .auth-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            padding: 30px 40px;
            width: 100%;
            max-width: 450px;
            border-top: 4px solid #5A9E4E;
        }
        .auth-card h2 {
            color: #3E7B27;
            margin-bottom: 20px;
            font-weight: 600;
            text-align: center;
        }
        .auth-card label {
            display: block;
            margin-bottom: 5px;
            color: #3E7B27;
            font-weight: 500;
        }
        .auth-card input,
        .auth-card select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #C9E0B0;
            border-radius: 8px;
            font-size: 14px;
            background: white;
            transition: border-color 0.2s;
        }
        .auth-card input:focus,
        .auth-card select:focus {
            outline: none;
            border-color: #5A9E4E;
            box-shadow: 0 0 0 2px rgba(90,158,78,0.2);
        }
        .auth-card button {
            width: 100%;
            background: #5A9E4E;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 30px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 5px;
        }
        .auth-card button:hover {
            background: #2C5E1A;
        }
        .auth-card .switch {
            margin-top: 20px;
            text-align: center;
            font-size: 0.9rem;
        }
        .auth-card .switch a {
            color: #5A9E4E;
            text-decoration: none;
        }
        .auth-card .switch a:hover {
            text-decoration: underline;
        }
        /* ---------- ALERT MESSAGES ---------- */
        .alert {
            background: #E8F5E9;
            border-left: 4px solid #5A9E4E;
            padding: 12px 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            color: #1F2F1A;
        }
        .alert-error {
            border-left-color: #dc3545;
            background: #fee;
        }
    </style>
</head>
<body>
    <div class="auth-card">
        <h2>Create Account</h2>
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>
        <c:if test="${not empty message}">
            <div class="alert">${message}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <label>Username</label>
            <input type="text" name="username" placeholder="Choose a username" required>

            <label>Email</label>
            <input type="email" name="email" placeholder="Your email address" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Create a password" required>

            <label>Role</label>
            <select name="role">
                <option value="customer">Customer</option>
                <option value="admin">Admin</option>
            </select>

            <button type="submit">Register</button>
        </form>
        <div class="switch">
            Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
        </div>
    </div>
</body>
</html>