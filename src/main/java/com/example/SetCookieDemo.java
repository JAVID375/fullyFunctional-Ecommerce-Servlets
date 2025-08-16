package com.example;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SetCookieDemo
 */
@WebServlet("/SetCookieDemo")
public class SetCookieDemo extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#HttpServlet()
     */
    public SetCookieDemo() {
        super();
    }

    /**
     * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        // Creating cookies
        Cookie cookie1 = new Cookie("user", "JohnDoe");
        Cookie cookie2 = new Cookie("theme", "dark");
        
        // Setting cookie expiry time (in seconds)
        cookie1.setMaxAge(60 * 60);  // 1 hour
        cookie2.setMaxAge(60 * 60 * 24); // 1 day
        
        // Adding cookies to the response
        response.addCookie(cookie1);
        response.addCookie(cookie2);
        
        out.println("<html><body>");
        out.println("<h3>Cookies have been set:</h3>");
        out.println("<p>user = Vamshi</p>");
        out.println("<p>theme = red</p>");
        out.println("</body></html>");
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Forward the POST request to the doGet method
        doGet(request, response);
    }
}
