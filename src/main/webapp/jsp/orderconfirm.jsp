<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmed</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <style>
        .order-card { max-width: 600px; margin: 50px auto; padding: 20px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .order-success { color: #28a745; }
        .product-img { max-width: 150px; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <%
            String productName = request.getParameter("productname");
            String price = request.getParameter("price"); // if you passed price
            String imagePath = request.getParameter("image"); // optional: pass image path from welcome.jsp
        %>

        <div class="order-card card text-center">
            <div class="card-body">
                <h2 class="order-success">Your Order is Confirmed!</h2>
                <p class="text-muted">Thank you for shopping with us.</p>

                <div class="row mt-4 align-items-center">
                    <div class="col-md-4">
                        <img src="<%= request.getContextPath() + "/" + imagePath %>" class="product-img" alt="<%= productName %>">
                    </div>
                    <div class="col-md-8 text-left">
                        <h5><%= productName %></h5>
                        <p class="text-success">Price: Rs <%= price %></p>
                        <p>Order ID: <strong>#<%= System.currentTimeMillis() %></strong></p>
                        <p>Expected Delivery: <strong>3-5 Business Days</strong></p>
                    </div>
               
        </div>
    </div>
</body>
</html>
