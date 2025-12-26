package com.controller;

import com.model.ProfileBean;
import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ProfileServlet")
@MultipartConfig
public class ProfileServlet extends HttpServlet {
    
    private String dbURL = "jdbc:derby://localhost:1527/student_profiles";
    private String user = "app";
    private String pass = "app";
    
    private ProfileBean getProfileById(String studentId) {
    ProfileBean profile = null;
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection conn = DriverManager.getConnection(dbURL, user, pass);
        
        String sql = "SELECT * FROM profile WHERE student_id = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, studentId);
        
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            profile = new ProfileBean();
            profile.setName(rs.getString("name"));
            profile.setStudentID(rs.getString("student_id"));
            profile.setProgram(rs.getString("program"));
            profile.setEmail(rs.getString("email"));
            profile.setHobbies(rs.getString("hobbies"));
            profile.setIntroduction(rs.getString("introduction"));
            profile.setPhoto(rs.getString("photo"));
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return profile;
}
    

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String studentId = request.getParameter("id");
    
    if (studentId != null) {
        ProfileBean profile = getProfileById(studentId);
        if (profile != null) {
            request.setAttribute("profile", profile);
            request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
            return;
        } else {
            response.sendRedirect("ProfileServlet");
            return;
        }
    }
        List<ProfileBean> profileList = new ArrayList<>();
        
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection(dbURL, user, pass);
            
            String search = request.getParameter("search");
            String sql;
            PreparedStatement ps;
            
            if (search != null && !search.trim().isEmpty()) {
                sql = "SELECT * FROM profile WHERE LOWER(name) LIKE LOWER(?) OR LOWER(student_id) LIKE LOWER(?)";
                ps = conn.prepareStatement(sql);
                String searchPattern = "%" + search.trim() + "%";
                ps.setString(1, searchPattern);
                ps.setString(2, searchPattern);
            } else {
                sql = "SELECT * FROM profile ORDER BY name";
                ps = conn.prepareStatement(sql);
            }
            
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProfileBean p = new ProfileBean();
                p.setName(rs.getString("name"));
                p.setStudentID(rs.getString("student_id"));
                p.setProgram(rs.getString("program"));
                p.setEmail(rs.getString("email"));
                p.setHobbies(rs.getString("hobbies"));
                p.setIntroduction(rs.getString("introduction"));
                p.setPhoto(rs.getString("photo"));
                profileList.add(p);
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("profileList", profileList);
        request.getRequestDispatcher("profileList.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProfileBean profile = new ProfileBean();
        profile.setName(request.getParameter("name"));
        profile.setStudentID(request.getParameter("studentId"));
        profile.setProgram(request.getParameter("program"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("intro"));

        Part filePart = request.getPart("photo");
        if (filePart != null && filePart.getSize() > 0) {
            InputStream is = filePart.getInputStream();
            ByteArrayOutputStream buffer = new ByteArrayOutputStream();
            byte[] data = new byte[4096];
            int nRead;
            while ((nRead = is.read(data, 0, data.length)) != -1) {
                buffer.write(data, 0, nRead);
            }
            profile.setPhoto(Base64.getEncoder().encodeToString(buffer.toByteArray()));
        }

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection(dbURL, user, pass);
            String sql = "INSERT INTO profile (name, student_id, program, email, hobbies, introduction, photo) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, profile.getName());
            ps.setString(2, profile.getStudentID());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.setString(7, profile.getPhoto());
            ps.executeUpdate();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ProfileServlet");
    }
}