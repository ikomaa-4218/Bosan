package com.login;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * LoginServlet handles user authentication
 */
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Demo credentials - In production, use database with hashed passwords
    private static final String VALID_USERNAME = "admin";
    private static final String VALID_PASSWORD = "password";
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validate credentials
        if (username != null && password != null && 
            username.equals(VALID_USERNAME) && password.equals(VALID_PASSWORD)) {
            
            // Create session
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes
            
            // Redirect to welcome page
            response.sendRedirect("welcome.jsp");
            
        } else {
            // Invalid credentials - redirect back to login with error
            response.sendRedirect("login.html?error=1");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to login page
        response.sendRedirect("login.html");
    }
}
