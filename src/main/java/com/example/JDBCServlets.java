package com.example;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/JDBCServlets")
public class JDBCServlets extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response type to HTML
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // JDBC connection objects
        Connection conn = null;
        Statement stmt = null;

        try {
            // Load Oracle JDBC Driver
            Class.forName("oracle.jdbc.driver.OracleDriver");

            // Database connection details
            String url = "jdbc:oracle:thin:@localhost:1521:XE";  // Change XE if your DB SID is different
            String username = "javid";
            String password = "javid123";

            // Connect to database
            conn = DriverManager.getConnection(url, username, password);
            stmt = conn.createStatement();

            // SQL Query
            String sql = "SELECT * FROM student";
            ResultSet rs = stmt.executeQuery(sql);

            // Start HTML
            out.println("<html><head><title>Student Data</title></head><body>");
            out.println("<h2>Student Table Data</h2>");
            out.println("<table border='1'>");
            out.println("<tr><th>ID</th><th>Name</th><th>Branch</th></tr>");

            int count = 0;

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String branch = rs.getString("branch");

                out.println("<tr><td>" + id + "</td><td>" + name + "</td><td>" + branch + "</td></tr>");
                count++;

                // Debug log
                System.out.println("Row fetched: ID=" + id + ", Name=" + name + ", Branch=" + branch);
            }

            out.println("</table>");

            // Show total rows fetched
            out.println("<p><b>Total Rows Fetched: " + count + "</b></p>");
            System.out.println("Total rows fetched from DB: " + count);

            out.println("</body></html>");

            // Close resources
            rs.close();
            stmt.close();
            conn.close();

        } catch (Exception e) {
            // Error handling
            out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out); // print full stack trace to browser
        }
    }

    // Handle POST requests the same way as GET
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
