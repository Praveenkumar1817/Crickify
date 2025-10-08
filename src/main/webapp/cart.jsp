<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f7f7f7;
            margin: 0;
            padding: 0;
        }

        header {
            background-color: #4CAF50;
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        main {
            max-width: 800px;
            margin: 40px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        .total {
            text-align: right;
            font-size: 1.2em;
            font-weight: bold;
            margin-top: 10px;
        }

        button {
            background-color: #4CAF50;
            color: white;
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 0.9em;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #45a049;
        }

        p.empty-cart {
            text-align: center;
            font-size: 1.1em;
            color: #888;
        }

        .remove-btn {
            background-color: #e74c3c;
        }

        .remove-btn:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
    <header>
        <h1>Your Shopping Cart</h1>
    </header>
    <main>
        <!-- Back to merchandise link -->
        <div style="text-align:right; margin-bottom:15px;">
            <a href="merchandise.jsp" style="text-decoration:none; background:#1a73e8; color:white; padding:8px 15px; border-radius:5px;">&#8592; Continue Shopping</a>
        </div>

        <%
            List<String> items = (List<String>) request.getAttribute("items");
            List<Integer> prices = (List<Integer>) request.getAttribute("prices");
            List<Integer> quantities = (List<Integer>) request.getAttribute("quantities");
            int total = 0;
        %>

        <% if (items != null && !items.isEmpty()) { %>
            <table>
                <tr>
                    <th>Item</th>
                    <th>Quantity</th>
                    <th>Price (₹)</th>
                    <th>Subtotal (₹)</th>
                    <th>Action</th>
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
                        <td>
                            <form action="cart" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="product" value="<%= items.get(i) %>">
                                <button type="submit" class="remove-btn">Remove</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </table>
            <div class="total">Total: ₹<%= total %></div>
            <form action="order" method="post">
    			<button type="submit">Place Order</button>
			</form>
            
        <% } else { %>
            <p class="empty-cart">Your cart is empty.</p>
        <% } %>
    </main>
</body>
</html>
