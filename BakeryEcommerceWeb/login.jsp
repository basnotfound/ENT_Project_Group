<%-- 
    Document   : LoginServlet
    Created on : 29 Mar 2026, 1:56:15 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Bakery Ecommerce - Login</title>
    <style>
        /* ---------- RESET & GLOBAL ---------- */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', 'Poppins', sans-serif;
            background: #F8F9F0;  /* same as home.jsp background */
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
            border-top: 4px solid #5A9E4E;  /* green accent */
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
        .auth-card input {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #C9E0B0;
            border-radius: 8px;      /* slightly rounded, not full circle */
            font-size: 14px;
            background: white;
            transition: border-color 0.2s;
        }
        .auth-card input:focus {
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
            border-radius: 30px;    /* rounded button to match home */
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
    </style>
</head>
<body>
    <div class="auth-card">
        <h2>Bakery Login</h2>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <label>Username</label>
            <input type="text" name="username" placeholder="Enter your username" required>
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter your password" required>
            <button type="submit">Login</button>
        </form>
        <div class="switch">
            Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Register</a>
        </div>
    </div>
</body>
</html>