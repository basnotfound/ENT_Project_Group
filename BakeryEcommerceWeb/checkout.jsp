<%-- 
    Document   : checkout
    Created on : 29 Mar 2026, 1:58:59 am
    Author     : User
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <title>Checkout</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .payment-method { margin: 10px 0; }
        .bank-options { margin-left: 20px; display: none; }
    </style>
    <script>
        function toggleBankOptions() {
            var transfer = document.getElementById("transferBank").checked;
            document.getElementById("bankOptions").style.display = transfer ? "block" : "none";
        }
    </script>
</head>
<body>
<h1>Checkout</h1>
<a href="${pageContext.request.contextPath}/cart">Back to Cart</a> | 
<c:if test="${not empty loggedInUser}">
    Welcome, ${loggedInUser.username} (<a href="${pageContext.request.contextPath}/logout">Logout</a>)
</c:if>

<h3>Total to pay: RM${cart.total}</h3>

<form action="${pageContext.request.contextPath}/processPayment" method="post">
    <div class="payment-method">
        <input type="radio" name="paymentMethod" value="online" id="onlineBank" checked onchange="toggleBankOptions()"> Online Bank<br>
        <input type="radio" name="paymentMethod" value="transfer" id="transferBank" onchange="toggleBankOptions()"> Transfer Bank
    </div>

    <div id="bankOptions" class="bank-options">
        <input type="radio" name="bank" value="Bank Islam"> Bank Islam<br>
        <input type="radio" name="bank" value="Maybank"> Maybank
    </div>

    <button type="submit">Proceed to Payment</button>
</form>
</body>
</html>