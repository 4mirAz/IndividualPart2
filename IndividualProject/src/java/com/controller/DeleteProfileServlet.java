package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DeleteProfileServlet")
public class DeleteProfileServlet extends HttpServlet {
    
    private String dbURL = "jdbc:derby://localhost:1527/student_profiles";
    private String user = "app";
    private String pass = "app";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String studentId = request.getParameter("studentId");
        HttpSession session = request.getSession();
        
        if (studentId != null && !studentId.trim().isEmpty()) {
            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                
                Connection conn = DriverManager.getConnection(dbURL, user, pass);
                String sql = "DELETE FROM profile WHERE student_id = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, studentId);
                
                int rowsDeleted = ps.executeUpdate();
                conn.close();
                
                if (rowsDeleted > 0) {
                    session.setAttribute("successMessage", "Profile deleted successfully!");
                } else {
                    session.setAttribute("errorMessage", "Profile not found!");
                }
                
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("errorMessage", "Error deleting profile: " + e.getMessage());
            }
        } else {
            session.setAttribute("errorMessage", "Invalid student ID!");
        }
        
        response.sendRedirect("ProfileServlet");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("ProfileServlet");
    }
}