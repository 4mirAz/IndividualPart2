<%@ page import="java.util.List, com.model.ProfileBean" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profiles</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #000814, #001d3d);
            color: #fff;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px;
        }
        
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            padding-bottom: 20px;
            border-bottom: 2px solid rgba(77, 163, 255, 0.3);
        }
        
        h1 {
            color: #4da3ff;
            font-size: 2.2rem;
            text-shadow: 0 0 15px rgba(77, 163, 255, 0.3);
        }
        
        .btn-create {
            padding: 12px 30px;
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: bold;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
        }
        
        .btn-create:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(40, 167, 69, 0.5);
        }
        
        .search-container {
            background: rgba(255, 255, 255, 0.07);
            padding: 25px;
            border-radius: 15px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(77, 163, 255, 0.2);
        }
        
        .search-form {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .search-input {
            flex: 1;
            min-width: 300px;
            padding: 14px 20px;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(77, 163, 255, 0.4);
            border-radius: 8px;
            color: white;
            font-size: 1rem;
            outline: none;
        }
        
        .search-input:focus {
            box-shadow: 0 0 15px rgba(77, 163, 255, 0.5);
            border-color: #4da3ff;
        }
        
        .search-btn {
            padding: 14px 30px;
            background: #4da3ff;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .search-btn:hover {
            background: #3d8bff;
            box-shadow: 0 0 15px rgba(77, 163, 255, 0.4);
        }
        
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }
        
        .card {
            background: rgba(255, 255, 255, 0.07);
            border-radius: 15px;
            padding: 25px;
            transition: all 0.3s ease;
            border: 1px solid rgba(77, 163, 255, 0.2);
            backdrop-filter: blur(10px);
            cursor: pointer;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0, 119, 255, 0.2);
            border-color: #4da3ff;
        }
        
        .card-header {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .card-photo {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #4da3ff;
        }
        
        .card-name {
            font-size: 1.4rem;
            color: #4da3ff;
            margin-bottom: 5px;
        }
        
        .card-id {
            color: #b8d9ff;
            font-size: 0.9rem;
        }
        
        .card-details {
            margin-top: 15px;
        }
        
        .detail-item {
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #e0e0e0;
        }
        
        .detail-item i {
            color: #4da3ff;
            width: 20px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            border: 2px dashed rgba(77, 163, 255, 0.3);
        }
        
        .empty-state h3 {
            color: #4da3ff;
            margin-bottom: 15px;
        }
        
        .back-btn {
            padding: 12px 25px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        .message-container { margin-bottom: 20px; }
        .success-message { 
            background: rgba(40, 167, 69, 0.2); 
            color: #28a745; 
            padding: 15px; 
            border-radius: 8px; 
            border: 1px solid rgba(40, 167, 69, 0.3);
            margin-bottom: 15px;
        }
        .error-message { 
            background: rgba(220, 53, 69, 0.2); 
            color: #dc3545; 
            padding: 15px; 
            border-radius: 8px; 
            border: 1px solid rgba(220, 53, 69, 0.3);
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>Students Profiles</h1>
            <a href="profile.jsp" class="btn-create">
                <span>+</span> Create New Profile
            </a>
        </header>
        
        <a href="index.jsp" class="back-btn">← Back to Home</a>
        
        <div class="search-container">
            <form action="ProfileServlet" method="GET" class="search-form">
                <input type="text" name="search" class="search-input" 
                       placeholder="Search by name or student ID..." 
                       value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
                <button type="submit" class="search-btn">🔍 Search</button>
                <% if (request.getParameter("search") != null && !request.getParameter("search").isEmpty()) { %>
                    <a href="ProfileServlet" class="search-btn" style="background: #6c757d;">Clear</a>
                <% } %>
            </form>
        </div>
        <div class="message-container">
    <%
       
        String successMessage = (String) session.getAttribute("successMessage");
        String errorMessage = (String) session.getAttribute("errorMessage");
        
        if (successMessage != null) {
            session.removeAttribute("successMessage");
    %>
        <div class="success-message">
            ✅ <%= successMessage %>
        </div>
    <%
        }
        
        if (errorMessage != null) {
            session.removeAttribute("errorMessage");
    %>
        <div class="error-message">
            ❌ <%= errorMessage %>
        </div>
    <%
        }
    %>
</div>
          
            

        <div class="card-grid">
        <%
            List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
            if (list == null || list.isEmpty()) {
        %>
            <div class="empty-state">
                <h3>No profiles found</h3>
                <p>Create your first student profile by clicking the "Create New Profile" button above.</p>
            </div>
        <%
            } else {
                for(ProfileBean p : list) {
        %>
            <a href="ProfileServlet?id=<%= p.getStudentID() %>" class="card">
                <div class="card-header">
                    <% if(p.getPhoto() != null && !p.getPhoto().isEmpty()) { %>
                        <img src="data:image/jpeg;base64,<%= p.getPhoto() %>" class="card-photo" alt="Profile">
                    <% } else { %>
                        <div class="card-photo" style="background: linear-gradient(45deg, #001d3d, #4da3ff); display: flex; align-items: center; justify-content: center; font-size: 24px;">
                            <%= p.getName().substring(0, 1).toUpperCase() %>
                        </div>
                    <% } %>
                    <div>
                        <div class="card-name"><%= p.getName() %></div>
                        <div class="card-id">ID: <%= p.getStudentID() %></div>
                    </div>
                </div>
                <div class="card-details">
                    <div class="detail-item">
                        <i>🎓</i>
                        <span><%= p.getProgram() %></span>
                    </div>
                    <div class="detail-item">
                        <i>📧</i>
                        <span><%= p.getEmail() %></span>
                    </div>
                    <% if(p.getHobbies() != null && !p.getHobbies().isEmpty()) { %>
                    <div class="detail-item">
                        <i>⚽</i>
                        <span><%= p.getHobbies().length() > 50 ? p.getHobbies().substring(0, 50) + "..." : p.getHobbies() %></span>
                    </div>
                    <% } %>
                </div>
            </a>
        <%
                }
            }
        %>
        </div>
    </div>
</body>
</html>