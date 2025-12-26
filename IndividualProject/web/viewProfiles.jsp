<%@ page import="com.model.ProfileBean" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
    if (profile == null) {
        response.sendRedirect("ProfileServlet");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= profile.getName() %> - Profile</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI'; }
        body { background: linear-gradient(135deg, #000814, #001d3d); color: #fff; min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 30px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; padding-bottom: 20px; border-bottom: 2px solid rgba(77, 163, 255, 0.3); }
        h1 { color: #4da3ff; font-size: 2.2rem; }
        .back-btn { padding: 12px 25px; background: rgba(255,255,255,0.1); color: white; text-decoration: none; border-radius: 8px; transition: all 0.3s ease; }
        .back-btn:hover { background: rgba(255,255,255,0.2); }
        .profile-container { display: grid; grid-template-columns: 300px 1fr; gap: 40px; background: rgba(255,255,255,0.07); padding: 40px; border-radius: 20px; border: 1px solid rgba(77, 163, 255, 0.3); }
        .profile-photo { width: 250px; height: 250px; border-radius: 50%; object-fit: cover; border: 4px solid #4da3ff; }
        .detail-grid { display: grid; grid-template-columns: 150px 1fr; gap: 15px; margin: 15px 0; }
        .intro-content { background: rgba(255,255,255,0.05); padding: 20px; border-radius: 10px; line-height: 1.6; }
        
        /* Delete Button Styles */
        .delete-section { margin-top: 30px; padding-top: 20px; border-top: 1px solid rgba(255, 0, 0, 0.3); }
        .delete-btn { padding: 12px 25px; background: linear-gradient(45deg, #dc3545, #c82333); color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: bold; transition: all 0.3s ease; display: flex; align-items: center; gap: 8px; }
        .delete-btn:hover { background: linear-gradient(45deg, #c82333, #bd2130); transform: translateY(-2px); box-shadow: 0 5px 15px rgba(220, 53, 69, 0.4); }
        
        /* Messages */
        .message-container { margin-bottom: 20px; }
        .success-message { background: rgba(40, 167, 69, 0.2); color: #28a745; padding: 15px; border-radius: 8px; border: 1px solid rgba(40, 167, 69, 0.3); }
        .error-message { background: rgba(220, 53, 69, 0.2); color: #dc3545; padding: 15px; border-radius: 8px; border: 1px solid rgba(220, 53, 69, 0.3); }
    </style>
    
    <script>
        function confirmDelete(studentName, studentId) {
            return confirm("Are you sure you want to delete " + studentName + "'s profile?\nThis action cannot be undone!");
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>👤 <%= profile.getName() %>'s Profile</h1>
            <a href="ProfileServlet" class="back-btn">← Back to All Profiles</a>
        </div>
        
        <div class="message-container">
            <%
                String successMessage = (String) session.getAttribute("successMessage");
                String errorMessage = (String) session.getAttribute("errorMessage");
                
                if (successMessage != null) {
                    session.removeAttribute("successMessage"); // Clear after displaying
            %>
                <div class="success-message">
                    ✅ <%= successMessage %>
                </div>
            <%
                }
                
                if (errorMessage != null) {
                    session.removeAttribute("errorMessage"); // Clear after displaying
            %>
                <div class="error-message">
                    ❌ <%= errorMessage %>
                </div>
            <%
                }
            %>
        </div>
        
        <div class="profile-container">
            <div class="profile-sidebar">
                <% if(profile.getPhoto() != null && !profile.getPhoto().isEmpty()) { %>
                    <img src="data:image/jpeg;base64,<%= profile.getPhoto() %>" class="profile-photo" alt="<%= profile.getName() %>">
                <% } else { %>
                    <div class="profile-photo" style="background: linear-gradient(45deg, #001d3d, #4da3ff); display: flex; align-items: center; justify-content: center; font-size: 4rem; color: white;">
                        <%= profile.getName().substring(0, 1).toUpperCase() %>
                    </div>
                <% } %>
                
                <h2 style="color: #4da3ff; margin: 20px 0 10px;"><%= profile.getName() %></h2>
                <p style="color: #b8d9ff;">ID: <%= profile.getStudentID() %></p>
                <p style="background: rgba(77, 163, 255, 0.2); padding: 10px 20px; border-radius: 50px; display: inline-block; color: #4da3ff; font-weight: bold; margin: 10px 0;">
                    <%= profile.getProgram() %>
                </p>
            </div>
            
            <div class="profile-details">
                <div class="section">
                    <h3 style="color: #4da3ff; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid rgba(77, 163, 255, 0.3);">📋 Personal Information</h3>
                    <div class="detail-grid">
                        <div style="color: #b8d9ff; font-weight: 600;">Full Name:</div>
                        <div><%= profile.getName() %></div>
                        
                        <div style="color: #b8d9ff; font-weight: 600;">Student ID:</div>
                        <div><%= profile.getStudentID() %></div>
                        
                        <div style="color: #b8d9ff; font-weight: 600;">Program:</div>
                        <div><%= profile.getProgram() %></div>
                        
                        <div style="color: #b8d9ff; font-weight: 600;">Email:</div>
                        <div><a href="mailto:<%= profile.getEmail() %>" style="color: #4da3ff;"><%= profile.getEmail() %></a></div>
                    </div>
                </div>
                
                <% if(profile.getHobbies() != null && !profile.getHobbies().isEmpty()) { %>
                <div class="section">
                    <h3 style="color: #4da3ff; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid rgba(77, 163, 255, 0.3);">⚽ Hobbies & Interests</h3>
                    <div style="background: rgba(77, 163, 255, 0.1); padding: 15px; border-radius: 8px;">
                        <%= profile.getHobbies() %>
                    </div>
                </div>
                <% } %>
                <br>
                
                <div class="section">
                    <h3 style="color: #4da3ff; margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid rgba(77, 163, 255, 0.3);">📝 Self Introduction</h3>
                    <div class="intro-content">
                        <%= profile.getIntroduction() != null ? profile.getIntroduction().replace("\n", "<br>") : "No introduction provided." %>
                    </div>
                </div>
                
                <div class="delete-section">
                    
                    <form id="deleteForm" action="DeleteProfileServlet" method="POST" 
                          onsubmit="return confirmDelete('<%= profile.getName() %>', '<%= profile.getStudentID() %>')">
                        <input type="hidden" name="studentId" value="<%= profile.getStudentID() %>">
                        <button type="submit" class="delete-btn">
                            🗑️ Delete Profile
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>