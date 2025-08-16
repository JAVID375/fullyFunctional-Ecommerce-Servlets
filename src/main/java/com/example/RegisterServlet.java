package com.example;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Retrieve form inputs
        int id = Integer.parseInt(request.getParameter("id")); // Getting ID from form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            // Load Oracle JDBC driver
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Connect to Oracle DB
            conn = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521:xe", "webapp", "webapp123");

            // Insert data into users table
            String sql = "INSERT INTO users (id, name, email, password, gender) VALUES (?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            pstmt.setString(2, name);
            pstmt.setString(3, email);
            pstmt.setString(4, password);
            pstmt.setString(5, gender);

            int rowsInserted = pstmt.executeUpdate();

            if (rowsInserted > 0) {
                String loginPage = request.getContextPath() + "/html/newlogin.html";

                out.println("<h2>Registration Successful!</h2>");
                out.println("<p>You will be redirected to login page in 5 seconds...</p>");
                out.println("<a href='" + loginPage + "'>Click here if not redirected</a>");

                // Redirect after 5 seconds
                response.setHeader("Refresh", "5; URL=" + loginPage);
            }else {
                out.println("<h2>Registration Failed.</h2>");
            }

        } catch (Exception e) {
            out.println("<h2>Error: " + e.getMessage() + "</h2>");
            e.printStackTrace();
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}
