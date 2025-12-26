<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create New Profile</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            width: 100%;
            margin: 0 auto;
        }
        
        .form-container {
            background: rgba(255, 255, 255, 0.07);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 0 40px rgba(0, 140, 255, 0.3);
            border: 1px solid rgba(77, 163, 255, 0.3);
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid rgba(77, 163, 255, 0.3);
        }
        
        h1 {
            color: #4da3ff;
            font-size: 2rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .back-btn {
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }
        
        .photo-section {
            text-align: center;
        }
        
        .preview-img {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #4da3ff;
            box-shadow: 0 0 20px rgba(0, 140, 255, 0.5);
            margin: 0 auto 20px;
            display: none;
        }
        
        .photo-placeholder {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            border: solid #4da3ff;
            background: linear-gradient(45deg, #001d3d, #003566);
            margin: 0 auto 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: #4da3ff;
            font-size: 0.9rem;
            box-shadow: 0 0 20px rgba(0, 140, 255, 0.3);
            cursor: pointer;
            transition: all 0.3s ease;
        }

        
        .placeholder-icon {
            font-size: 2rem;
            margin-bottom: 10px;
            opacity: 0.8;
        }
        
        .file-input-container {
            margin-top: 20px;
        }
        
        .file-label {
            display: inline-block;
            padding: 12px 25px;
            background: #4da3ff;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .file-label:hover {
            background: #3d8bff;
            box-shadow: 0 0 15px rgba(77, 163, 255, 0.4);
        }
        
        input[type="file"] {
            display: none;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #b8d9ff;
            font-weight: 600;
        }
        
        input, textarea, select {
            width: 100%;
            padding: 14px;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(77, 163, 255, 0.3);
            border-radius: 8px;
            color: white;
            font-size: 1rem;
            outline: none;
            transition: all 0.3s ease;
        }
        
        input:focus, textarea:focus, select:focus {
            border-color: #4da3ff;
            box-shadow: 0 0 15px rgba(77, 163, 255, 0.5);
            background: rgba(255, 255, 255, 0.15);
        }
        
        .full-width {
            grid-column: 1 / -1;
        }
        
        .submit-btn {
            width: 100%;
            padding: 16px;
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
            grid-column: 1 / -1;
        }
        
        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
            background: linear-gradient(45deg, #218838, #1ea085);
        }
        
        .form-note {
            grid-column: 1 / -1;
            text-align: center;
            margin-top: 20px;
            color: #8bb9ff;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .form-container {
                padding: 25px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="header">
                <h1> Create New Profile</h1>
                <a href="ProfileServlet" class="back-btn">← Back to List</a>
            </div>
            
            <form action="ProfileServlet" method="post" enctype="multipart/form-data" class="form-grid">
                <div class="photo-section">
                    <img id="preview" class="preview-img" src="" alt="Profile Photo">
                    <div id="placeholder" class="photo-placeholder" >
                        Upload Photo
                    </div>
                    
                    <div class="file-input-container">
                        <label for="photo" class="file-label"> Choose Profile Photo</label>
                        <input type="file" id="photo" name="photo" accept="image/*" onchange="previewImage(event)" required>
                    </div>
                </div>
                
                <div class="form-section">
                    <div class="form-group">
                        <label for="name">Full Name *</label>
                        <input type="text" id="name" name="name" placeholder="Enter full name" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="studentId">Student ID *</label>
                        <input type="text" id="studentId" name="studentId" placeholder="Enter student ID" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="program">Program *</label>
                        <input type="text" id="program" name="program" placeholder="e.g., Computer Science" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email" placeholder="student@example.com" required>
                    </div>
                </div>
                
                <div class="form-group full-width">
                    <label for="hobbies">Hobbies & Interests</label>
                    <input type="text" id="hobbies" name="hobbies" placeholder="e.g., Programming, Sports, Music, Reading" required>
                </div>
                
                <div class="form-group full-width">
                    <label for="intro">Self Introduction *</label>
                    <textarea id="intro" name="intro" rows="5" placeholder="Tell us about yourself..." required></textarea>
                </div>
                
                <button type="submit" class="submit-btn">Create Profile</button>
                
                <div class="form-note">
                    * All fields are required. Profile photo must be in JPG, PNG, or GIF format.
                </div>
            </form>
        </div>
    </div>

    <script>
        function previewImage(event) {
            const img = document.getElementById("preview");
            const placeholder = document.getElementById("placeholder");
            
            if (event.target.files && event.target.files[0]) {
                img.src = URL.createObjectURL(event.target.files[0]);
                img.classList.add("preview-img");
                img.style.display = "block";
                placeholder.style.display = "none";
            } else {
                img.style.display = "none";
                placeholder.style.display = "flex";
            }
        }
        
        // Initialize on page load
        document.addEventListener('DOMContentLoaded', function() {
            const img = document.getElementById("preview");
            const placeholder = document.getElementById("placeholder");
            
            if (!img.src || img.src === "") {
                img.style.display = "none";
                placeholder.style.display = "flex";
            }
        });
    </script>
</body>
</html>