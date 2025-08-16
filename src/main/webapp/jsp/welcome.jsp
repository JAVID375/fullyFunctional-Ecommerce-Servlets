<%@ page import="java.util.List" %>
<%@ page import="com.example.model.Product" %>
<!DOCTYPE html>
<html>
<head>
    <title>Jaws Stores</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style> 
    .nav-item.dropdown:hover .dropdown-menu {
    display: block;
    margin-top: 0; /* removes gap so it looks smooth */
}
   .navbar-black {
    background-color: #000 !important; /* Pure black */
}
#offerCarousel {
  border: 2px solid #d1e7ff; /* light blue border */
  border-radius: 10px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  margin-top: 10px;
  transition: transform 0.3s ease, box-shadow 0.3s ease; /* smooth effect */
}

#offerCarousel:hover {
  transform: scale(1.02); /* slight zoom */
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
}
  body {
  background-color: #f0f8ff; /* Alice Blue */
}

 .carousel-control-prev-icon {
      background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3e%3cpath fill='black' d='M5.5 0l-4 4 4 4V0z'/%3e%3c/svg%3e");
    }

    /* Right arrow */
    .carousel-control-next-icon {
      background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3e%3cpath fill='black' d='M2.5 0l4 4-4 4V0z'/%3e%3c/svg%3e");
    }
    h1{
    color : black;
    
    
    }
   .Footer{
   height:250px;
   background-color:black;
   }
    h2{
    color:white;
    }
    #foot{
    color:white;
    
    }
    li{
    margin:10px;
    }
    
    .card {
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
    transform: scale(1.05);  /* zooms forward */
    z-index: 10;             /* ensures it comes above others */
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3); /* stronger shadow */
}
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #000; height:70px;">
  <div class="container-fluid">
    <a class="navbar-brand d-flex align-items-center" href="#">
      <img src="<%=request.getContextPath()%>/images/logo.jpg" alt="Logo" height="70px" margin="0px" width="120px" class="me-2">
      <span class="fw-bold">Jaws Stores</span>
    </a>
    
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="#">My Cart</a></li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Menu</a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Profile</a></li>
            <li><a class="dropdown-item" href="#">Address</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="#">Logout</a></li>
          </ul>
        </li>
        <li class="nav-item"><a class="nav-link" href="#">Discount Sales</a></li>
      </ul>

      <form class="d-flex" role="search">
        <input class="form-control me-2" type="search" placeholder="Search for Products,Brands and More"  style="width:310px;" >
        <button class="btn btn-outline-success" type="submit" >Search</button>
      </form>
    </div>
  </div>
</nav>

<!-- Carousel Section -->
<div id="offerCarousel" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="<%=request.getContextPath()%>/images/freedom.jpg" class="d-block w-100" alt="Offer 1" style="height: 350px; ">
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/Newsfreedomtv.jpg" class="d-block w-100" alt="Offer 2" style="height: 350px; object-fit: cover;">
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/electrosale1.jpg" class="d-block w-100" alt="Offer 3" style="height: 350px; ">
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/fashionsale.png" class="d-block w-100" alt="Offer 3" style="height: 350px; object-fit: cover;">
    </div>
  </div>

  <!-- Controls -->
  <button class="carousel-control-prev" type="button" data-bs-target="#offerCarousel" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#offerCarousel" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>


<!-- Products -->
<div class="container mt-4">
<h1>Electronic  Sales</h1>
    <div class="row">
        <%
            List<Product> Electronics = (List<Product>) request.getAttribute("electronicsProducts");
            if (Electronics != null) {
                for (Product p : Electronics) {
        %>
        <div class="col-md-3 mb-4">
            <div class="card">
                <img src="<%= request.getContextPath() + "/" + p.getImagePath() %>" 
                     class="card-img-top" alt="<%= p.getName() %>">
                <div class="card-body">
                    <h5 class="card-title"><%= p.getName() %></h5>
                    <p class="card-text"><%= p.getDescription() %></p>
                    <p class="card-text text-success">Rs <%= p.getPrice() %></p>
                    <a href="<%=request.getContextPath() %>/jsp/cart.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-primary">Add to Cart</a>
                    <a href="<%=request.getContextPath() %>/jsp/orderconfirm.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-success">Buy Now</a>
                </div>
            </div>
        </div>
        <% 
                }
            }
        %>
    </div>
</div>

<div class="container mt-4">
<h1>Fashion Sales</h1>
    <div class="row">
        <%
            List<Product> fashion = (List<Product>) request.getAttribute("fashionProducts");
            if (fashion != null) {
                for (Product p : fashion) {
        %>
        <div class="col-md-3 mb-4">
            <div class="card">
                <img src="<%= request.getContextPath() + "/" + p.getImagePath() %>" 
                     class="card-img-top" alt="<%= p.getName() %>">
                <div class="card-body">
                    <h5 class="card-title"><%= p.getName() %></h5>
                    <p class="card-text"><%= p.getDescription() %></p>
                    <p class="card-text text-success">Rs <%= p.getPrice() %></p>
                     <a href="<%=request.getContextPath() %>/jsp/cart.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-primary">Add to Cart</a>
                    <a href="<%=request.getContextPath() %>/jsp/orderconfirm.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-success">Buy Now</a>
                </div>
            </div>
        </div>
        <% 
                }
            }
        %>
    </div>
</div>

<div class="container mt-4">
<h1>Home Decorations</h1>
    <div class="row">
        <%
            List<Product> decorations = (List<Product>) request.getAttribute("decorProducts");
            if (decorations != null) {
                for (Product p : decorations) {
        %>
        <div class="col-md-3 mb-4">
            <div class="card">
                <img src="<%= request.getContextPath() + "/" + p.getImagePath() %>" 
                     class="card-img-top" alt="<%= p.getName() %>">
                <div class="card-body">
                    <h5 class="card-title"><%= p.getName() %></h5>
                    <p class="card-text"><%= p.getDescription() %></p>
                    <p class="card-text text-success">Rs <%= p.getPrice() %></p>
                     <a href="<%=request.getContextPath() %>/jsp/cart.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-primary">Add to Cart</a>
                    <a href="<%=request.getContextPath() %>/jsp/orderconfirm.jsp?productname=<%= java.net.URLEncoder.encode(p.getName(), "UTF-8") %>&price=<%=p.getPrice()%>&image=<%=p.getImagePath() %>" class="btn btn-success">Buy Now</a>
                </div>
            </div>
        </div>
        <% 
                }
            }
        %>
    </div>
</div>
<!-- Footer -->
<footer class="bg-dark text-light pt-5 pb-4 mt-5">
    <div class="container">
        <div class="row">

            <!-- About -->
            <div class="col-md-3 col-sm-6 mb-4">
                <h5>About Jaws Stores</h5>
                <p>Your one-stop shop for Electronics, Fashion, and Home Decor. Quality products at the best prices!</p>
            </div>

            <!-- Quick Links -->
            <div class="col-md-3 col-sm-6 mb-4">
                <h5>Quick Links</h5>
                <ul class="list-unstyled">
                    <li><a href="#" class="text-light text-decoration-none">Home</a></li>
                    <li><a href="#" class="text-light text-decoration-none">My Cart</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Profile</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Contact Us</a></li>
                </ul>
            </div>

            <!-- Customer Service -->
            <div class="col-md-3 col-sm-6 mb-4">
                <h5>Customer Service</h5>
                <ul class="list-unstyled">
                    <li><a href="#" class="text-light text-decoration-none">FAQ</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Returns</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Shipping Info</a></li>
                    <li><a href="#" class="text-light text-decoration-none">Privacy Policy</a></li>
                </ul>
            </div>

            <!-- Contact Info -->
            <div class="col-md-3 col-sm-6 mb-4">
                <h5>Contact Us</h5>
                <p><i class="bi bi-geo-alt-fill"></i> 1-6-230x, Mahabubabad, India</p>
                <p><i class="bi bi-telephone-fill"></i> +91 6302371592</p>
                <p><i class="bi bi-envelope-fill"></i> support@jawsstores.com</p>
                <div>
                    <a href="https://www.facebook.com/" class="text-light me-2"><i class="bi bi-facebook"></i></a>
                    <a href="https://x.com/home" class="text-light me-2"><i class="bi bi-twitter"></i></a>
                    <a href="https://www.instagram.com/" class="text-light me-2"><i class="bi bi-instagram"></i></a>
                    <a href="https://www.linkedin.com/in/shaik-javid-34758b2b2/" class="text-light me-2"><i class="bi bi-linkedin"></i></a>
                    <a href="https://www.youtube.com/" class="text-light"><i class="bi bi-youtube"></i></a>
                </div>
            </div>

        </div>

        <hr class="bg-light">

        <!-- Footer Bottom -->
        <div class="row">
            <div class="col-md-12 text-center">
                <p class="mb-0">&copy; 1906 Jaws Stores. All Rights Reserved.</p>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap Icons (Optional for social media icons) -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
