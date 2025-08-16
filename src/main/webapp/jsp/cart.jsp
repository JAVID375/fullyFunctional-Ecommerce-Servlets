<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your cart</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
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
            double price = Double.parseDouble(request.getParameter("price")); 
            String imagePath = request.getParameter("image"); 

            // Get quantity from request, default = 1
            int quantity = 1;
            if (request.getParameter("quantity") != null) {
                quantity = Integer.parseInt(request.getParameter("quantity"));
            }

            double totalPrice = price * quantity;
        %>

        <div class="order-card card text-center">
            <div class="card-body">
                <h2 class="order-success">Your Order is Added to Cart!</h2>

                <div class="row mt-4 align-items-center">
                    <div class="col-md-4">
                        <img src="<%= request.getContextPath() + "/" + imagePath %>" class="product-img" alt="<%= productName %>">
                    </div>
                    <div class="col-md-8 text-left">
                        <h5><%= productName %></h5>

                        <!-- Quantity Form -->
                        <form action="cart.jsp" method="get">
                            <input type="hidden" name="productname" value="<%= productName %>">
                            <input type="hidden" name="price" value="<%= price %>">
                            <input type="hidden" name="image" value="<%= imagePath %>">

                            <label for="quantity">Quantity:</label>
                            <select name="quantity" id="quantity" class="form-select" onchange="this.form.submit()">
                                <option value="1" <%= (quantity==1)?"selected":"" %>>1</option>
                                <option value="2" <%= (quantity==2)?"selected":"" %>>2</option>
                                <option value="3" <%= (quantity==3)?"selected":"" %>>3</option>
                                <option value="4" <%= (quantity==4)?"selected":"" %>>4</option>
                                <option value="5" <%= (quantity==5)?"selected":"" %>>5</option>
                            </select>
                        </form>

                        <!-- Price -->
                        <p class="text-success mt-3">Price: Rs <%= totalPrice %></p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
