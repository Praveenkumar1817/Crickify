<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="java.sql.Timestamp"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f7f7f7; margin: 0; padding: 0; }
        header { background-color: #4CAF50; color: white; padding: 20px; text-align: center; }
        main { max-width: 900px; margin: 40px auto; padding: 20px; background: white; border-radius: 8px; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
        th { background-color: #f2f2f2; }
        tr:hover { background-color: #f9f9f9; }
        .total { font-weight: bold; text-align: right; margin-top: 10px; }
        a.button { text-decoration:none; background:#1a73e8; color:white; padding:8px 15px; border-radius:5px; }
    </style>
</head>
<body>
<header>
    <h1>My Orders</h1>
    <div style="text-align:center; margin-top:10px;">
        <a href="merchandise.jsp" class="button">&#8592; Back to Shopping</a>
        <a href="cart" class="button">&#128722; View Cart</a>
    </div>
</header>
<main>
<%
    List<String> items = (List<String>) request.getAttribute("items");
    List<Integer> prices = (List<Integer>) request.getAttribute("prices");
    List<Integer> quantities = (List<Integer>) request.getAttribute("quantities");
    List<Timestamp> orderDates = (List<Timestamp>) request.getAttribute("orderDates");

    if (items == null) items = new ArrayList<>();
    if (prices == null) prices = new ArrayList<>();
    if (quantities == null) quantities = new ArrayList<>();
    if (orderDates == null) orderDates = new ArrayList<>();

    int total = 0;
%>

<% if (!items.isEmpty()) { %>
    <table>
        <tr>
            <th>Item</th>
            <th>Quantity</th>
            <th>Price (₹)</th>
            <th>Subtotal (₹)</th>
            <th>Order Date</th>
        </tr>
        <% for (int i = 0; i < items.size(); i++) {
               int subtotal = prices.get(i) * quantities.get(i);
               total += subtotal;
        %>
            <tr>
                <td><%= items.get(i) %></td>
                <td><%= quantities.get(i) %></td>
                <td><%= prices.get(i) %></td>
                <td><%= subtotal %></td>
                <td><%= orderDates.get(i) %></td>
            </tr>
        <% } %>
    </table>
    <div class="total">Total Amount of all orders displayed: ₹<%= total %></div>
<% } else { %>
    <p style="text-align:center; font-size:1.1em; color:#888;">You have no orders yet.</p>
<% } %>
</main>
</body>
</html>
