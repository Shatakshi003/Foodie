<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.foodie.model.User" %>
<%@ page import="com.foodie.model.CartItem" %>
<%@ page import="java.util.ArrayList" %>
<%
    User user = (User) session.getAttribute("user");

	ArrayList<CartItem> cart = (ArrayList<CartItem>) session.getAttribute("cart");
	int cartCount = (cart != null) ? cart.size() : 0;


    String[][] foodItems = {
        {"Pizza", "₹249"},
        {"Burger", "₹149"},
        {"Fries", "₹99"},
        {"Biryani", "₹199"},
        {"Pasta", "₹179"},
        {"Momos", "₹129"},
        {"Sandwich", "₹89"},
        {"Ice Cream", "₹79"}
    };
%>
<html>
<head>
    <title>Foodie Express - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">

	<style>
        body {
            background-color: #fff5ec;
            font-family: 'Segoe UI', sans-serif;
        }
        .container {
            margin-top: 50px;
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        .header h2 {
            color: #ff5722;
        }
        .user-info {
            text-align: right;
            margin-bottom: 20px;
        }
        .table thead {
            background-color: #ff5722;
            color: white;
        }
        .order-section {
            margin-top: 30px;
        }
        .btn-orange {
            background-color: #ff5722;
            border: none;
            color: white;
        }
        .btn-orange:hover {
            background-color: #e64a19;
        }
    </style>

</head>
<body>


<div class="container mt-4">
    <div class="header d-flex justify-content-between align-items-center">
        <h2>🍽 Foodie Express</h2>
        <div>
            <% if (user != null) { %>
                Hello, <strong><%= user.getName() %></strong> |
                <a href="cart.jsp" class="btn btn-light btn-sm">🛒 View Cart (<%= cartCount %>)</a>
                <a href="logout.jsp" class="btn btn-warning btn-sm">Logout</a>
            <% } else { %>
                <a href="login.jsp" class="btn btn-light btn-sm">Login</a>
                <a href="register.jsp" class="btn btn-warning btn-sm">Register</a>
            <% } %>
        </div>
    </div>

    <h3 class="mt-5">📋 Available Food Items</h3>
    <div class="row mt-4">
        <% for (String[] item : foodItems) { %>
            <div class="col-md-3">
                <div class="food-card">
                    <h5><%= item[0] %></h5>
                    <p class="text-muted"><%= item[1] %></p>

                    <% if (user != null) { %>
                        <!-- Add to Cart Form -->
                        <form action="addToCart" method="post">
                            <input type="hidden" name="item" value="<%= item[0] %>">
                            <input type="hidden" name="price" value="<%= item[1] %>">
                            <input type="hidden" name="redirect" value="index">
                            <button type="submit" class="btn btn-orange btn-sm mt-2">Add to Cart</button>
                        </form>
                    <% } else { %>
                        <a href="login.jsp" class="btn btn-outline-secondary btn-sm mt-2">Login to Order</a>
                    <% } %>
                </div>
            </div>
        <% } %>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>

</body>
</html>
