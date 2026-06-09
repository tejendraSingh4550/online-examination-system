<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="models.User" %>

<%

User user =
(User) session.getAttribute("user");

if(user == null){

    response.sendRedirect("../login.jsp");
    return;
}

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Settings</title>

<link rel="preconnect"
href="https://fonts.googleapis.com">

<link rel="preconnect"
href="https://fonts.gstatic.com"
crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:'Poppins',sans-serif;

    background:
    linear-gradient(
    135deg,
    #eef2ff,
    #f8fafc);

    min-height:100vh;
}

/* NAVBAR */

.navbar{

    width:100%;

    padding:18px 35px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    box-shadow:
    0 8px 25px rgba(0,0,0,0.12);
}

.logo{

    font-size:28px;
    font-weight:700;

    color:white;
}

.right{

    display:flex;
    align-items:center;

    gap:18px;
}

.logout-btn{

    padding:10px 18px;

    background:white;

    color:#11998e;

    border-radius:30px;

    text-decoration:none;

    font-weight:600;

    transition:0.3s;
}

.logout-btn:hover{

    background:#0F172A;
    color:white;
}

/* CONTENT */

.content{

    display:flex;
    justify-content:center;
    align-items:flex-start;

    padding:40px 20px;
}

/* CARD */

.settings-card{

    width:500px;

    background:
    rgba(255,255,255,0.88);

    backdrop-filter:blur(10px);

    border-radius:28px;

    padding:35px;

    box-shadow:
    0 18px 40px rgba(0,0,0,0.08);
}

.settings-card h1{

    font-size:34px;

    color:#0F172A;

    margin-bottom:10px;
}

.settings-card p{

    color:#64748B;

    margin-bottom:30px;
}

/* PROFILE */

.profile-box{

    background:#F8FAFC;

    padding:22px;

    border-radius:18px;

    margin-bottom:28px;
}

.profile-item{

    margin-bottom:18px;
}

.profile-item:last-child{

    margin-bottom:0;
}

.label{

    color:#64748B;

    font-size:14px;

    margin-bottom:6px;
}

.value{

    font-size:17px;

    color:#0F172A;

    font-weight:600;
}

/* FORM */

.form-group{

    margin-bottom:20px;
}

.form-group label{

    display:block;

    margin-bottom:8px;

    color:#334155;

    font-weight:500;
}

.form-group input{

    width:100%;

    padding:14px;

    border-radius:14px;

    border:
    1px solid #CBD5E1;

    outline:none;

    font-size:15px;

    transition:0.3s;
}

.form-group input:focus{

    border-color:#11998e;

    box-shadow:
    0 0 0 4px rgba(17,153,142,0.15);
}

/* BUTTON */

.btn{

    width:100%;

    padding:14px;

    border:none;

    border-radius:16px;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    font-size:16px;

    font-weight:600;

    cursor:pointer;

    transition:0.3s;
}

.btn:hover{

    transform:scale(1.02);

    box-shadow:
    0 10px 20px rgba(17,153,142,0.35);
}

/* BACK */

.back-btn{

    display:inline-block;

    margin-top:20px;

    text-decoration:none;

    color:#11998e;

    font-weight:600;
}

/* MOBILE */

@media(max-width:600px){

    .settings-card{

        width:100%;
    }
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        ⚙ Settings
    </div>

    <div class="right">

        <a href="../logout"
           class="logout-btn">

           Logout

        </a>

    </div>

</div>

<div class="content">

    <div class="settings-card">

        <h1>
            Account Settings
        </h1>

        <p>
            Manage your profile and password 🔐
        </p>

        <!-- PROFILE -->

        <div class="profile-box">

            <div class="profile-item">

                <div class="label">
                    Full Name
                </div>

                <div class="value">
                    <%= user.getName() %>
                </div>

            </div>

            <div class="profile-item">

                <div class="label">
                    Email Address
                </div>

                <div class="value">
                    <%= user.getEmail() %>
                </div>

            </div>

            <div class="profile-item">

                <div class="label">
                    Role
                </div>

                <div class="value">
                    <%= user.getRole() %>
                </div>

            </div>

        </div>

        <!-- PASSWORD FORM -->

        <form action="../changePassword"
              method="post">

            <div class="form-group">

                <label>
                    Current Password
                </label>

                <input type="password"
                       name="currentPassword"
                       required>

            </div>

            <div class="form-group">

                <label>
                    New Password
                </label>

                <input type="password"
                       name="newPassword"
                       required>

            </div>

            <div class="form-group">

                <label>
                    Confirm Password
                </label>

                <input type="password"
                       name="confirmPassword"
                       required>

            </div>

            <button type="submit"
                    class="btn">

                Update Password

            </button>

        </form>

        <a href="exams.jsp"
           class="back-btn">

           ← Back to Dashboard

        </a>

    </div>

</div>

</body>

</html>
