package com.example;

import com.example.model.Product;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // DB connection details (update as per your DB)
        String jdbcURL = "jdbc:oracle:thin:@localhost:1521:xe";
        String dbUser = "webapp";
        String dbPassword = "webapp123";

        try (Connection con = DriverManager.getConnection(jdbcURL, dbUser, dbPassword)) {

            ProductDAO productDAO = new ProductDAO(con);
            List<Product> fashionProducts = productDAO.getAllProductsFashion();
            List<Product> decorProducts = productDAO.getAllProductsDecor();
            List<Product> electronicsProducts = productDAO.getAllProductsElectro();

            // Set products list in request scope
            request.setAttribute("fashionProducts", fashionProducts);
            request.setAttribute("decorProducts", decorProducts);
            request.setAttribute("electronicsProducts", electronicsProducts);
            
            // Forward to JSP
            request.getRequestDispatcher("/jsp/welcome.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Database error", e);
        }
    }
}
