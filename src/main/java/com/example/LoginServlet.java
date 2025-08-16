package com.example;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    public LoginServlet() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs=null;
        
        try {
        	Class.forName("oracle.jdbc.driver.OracleDriver");
        	
        	conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "webapp", "webapp123");
        	
        	
        	String sql="Select name from users where email=? and password =?";
        	pstmt = conn.prepareStatement(sql);
        	pstmt.setString(1, email);
        	pstmt.setString(2,password);
            rs=pstmt.executeQuery();
            
            
            if (rs.next()) {
                String name = rs.getString("name");

                HttpSession session = request.getSession();
                session.setAttribute("userName", name);

                // Redirect to ProductServlet instead of welcome.jsp
                response.sendRedirect(request.getContextPath() + "/products");
            } else {
                out.println("<h3 style='color:red;'>Invalid email or password!</h3>");
                out.println("<a href='html/newlogin.html'>Try Again</a>");
            }

              }catch (Exception e) {
                        out.println("<h3>Error: " + e.getMessage() + "</h3>");
                        e.printStackTrace();
                    } finally {
                        // Step 7: Close resources
                        try { if (rs != null) rs.close(); } catch (Exception e) {}
                        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
                        try { if (conn != null) conn.close(); } catch (Exception e) {}
                    }
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
