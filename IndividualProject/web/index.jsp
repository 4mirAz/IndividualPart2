<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile System</title>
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
        }
        
        .container {
            max-width: 1200px;
            width: 100%;
            padding: 0 20px;
        }
        
        .landing-box {
            text-align: center;
            background: rgba(255, 255, 255, 0.07);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 60px 40px;
            box-shadow: 0 0 40px rgba(0, 140, 255, 0.4);
            border: 1px solid rgba(77, 163, 255, 0.3);
            max-width: 600px;
            margin: 0 auto;
        }
        
        .landing-box h1 {
            color: #4da3ff;
            font-size: 2.5rem;
            margin-bottom: 20px;
            text-shadow: 0 0 15px rgba(77, 163, 255, 0.5);
        }
        
        .landing-box p {
            font-size: 1.2rem;
            margin-bottom: 40px;
            color: #b8d9ff;
            line-height: 1.6;
        }
        
        .btn-start {
            display: inline-block;
            padding: 15px 40px;
            background: linear-gradient(45deg, #0077ff, #00ccff);
            color: white;
            text-decoration: none;
            font-size: 1.1rem;
            font-weight: bold;
            border-radius: 50px;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 119, 255, 0.4);
            letter-spacing: 1px;
        }
        
        .btn-start:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 119, 255, 0.6);
            background: linear-gradient(45deg, #0066dd, #00b8e6);
        }
        
        .features {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 50px;
            flex-wrap: wrap;
        }
        
        .feature-item {
            background: rgba(255, 255, 255, 0.05);
            padding: 20px;
            border-radius: 15px;
            width: 180px;
            border: 1px solid rgba(77, 163, 255, 0.2);
        }
        
        .feature-item i {
            font-size: 2rem;
            color: #4da3ff;
            margin-bottom: 15px;
        }
        
        .feature-item h3 {
            color: #4da3ff;
            margin-bottom: 10px;
            font-size: 1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="landing-box">
            <h1> Profile Management System</h1>
            <p>Welcome to the profile management system. Create, view and delete student profiles with ease.</p>
            <a href="ProfileServlet" class="btn-start">View All Profiles</a>
            
            
        </div>
    </div>
</body>
</html>