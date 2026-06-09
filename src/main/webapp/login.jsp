<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>ExamPortal Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            width: 400px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .logo {
            text-align: center;
            margin-bottom: 24px;
        }

        .logo h2 {
            color: #1D9E75;
            font-size: 24px;
        }

        .logo p {
            color: #888;
            font-size: 14px;
            margin-top: 4px;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 16px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
        }

        input:focus {
            outline: none;
            border-color: #1D9E75;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #1D9E75;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
        }

        button:hover {
            background: #0F6E56;
        }

        .error {
            background: #ffebeb;
            color: #c0392b;
            padding: 10px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            text-align: center;
        }

        .register-link {
            text-align: center;
            margin-top: 16px;
        }

        .register-link a {
            text-decoration: none;
            color: #1D9E75;
            font-weight: bold;
        }

    </style>
</head>

<body>

<div class="card">

    <div class="logo">
        <h2>🎓 ExamPortal</h2>
        <p>Online Examination System</p>
    </div>

    <% if(request.getParameter("error") != null) { %>
        <div class="error">❌ Wrong email or password!</div>
    <% } %>

    <form action="login" method="post">

        <input type="email" 
               name="email" 
               placeholder="Email Address" 
               required />

        <input type="password" 
               name="password" 
               placeholder="Password" 
               required />

        <button type="submit">Login</button>

    </form>

    <div class="register-link">
        <a href="signup.jsp">New User? Register Here</a>
    </div>

</div>

</body>
</html>