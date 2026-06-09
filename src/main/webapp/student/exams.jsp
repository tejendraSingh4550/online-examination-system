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

<title>Exam Portal</title>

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

    display:flex;
}

/* SIDEBAR */

.sidebar{

    width:260px;

    background:
    linear-gradient(
    180deg,
    #0F172A,
    #1E293B);

    color:white;

    padding:30px 22px;

    position:fixed;

    top:0;
    left:0;
    bottom:0;

    transition:0.3s;

    z-index:2000;
}

.sidebar.hide{

    left:-260px;
}

.logo-side{

    font-size:30px;

    font-weight:700;

    margin-bottom:40px;

    text-align:center;
}

.menu{

    display:flex;
    flex-direction:column;

    gap:14px;
}

.menu a{

    color:#E2E8F0;

    text-decoration:none;

    padding:14px 18px;

    border-radius:14px;

    transition:0.3s;

    font-size:16px;

    font-weight:500;
}

.menu a:hover{

    background:#11998e;

    transform:translateX(5px);
}

/* MAIN */

.main{

    width:100%;

    margin-left:260px;

    transition:0.3s;
}

.main.full{

    margin-left:0;
}

/* NAVBAR */

.navbar{

    width:100%;

    padding:20px 35px;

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

    position:sticky;
    top:0;

    z-index:1000;
}

.left-nav{

    display:flex;
    align-items:center;

    gap:18px;
}

.menu-btn{

    width:50px;
    height:50px;

    border:none;

    border-radius:50%;

    background:white;

    color:#11998e;

    font-size:24px;

    cursor:pointer;

    transition:0.3s;

    font-weight:bold;
}

.menu-btn:hover{

    transform:rotate(90deg);
}

.logo{

    font-size:30px;
    font-weight:700;

    color:white;
}

.user-section{

    display:flex;
    align-items:center;
    gap:18px;
}

.welcome{

    color:white;

    font-size:17px;
    font-weight:500;
}

.logout-btn{

    padding:11px 22px;

    background:white;
    color:#11998e;

    text-decoration:none;

    border-radius:30px;

    font-weight:600;

    transition:0.3s;
}

.logout-btn:hover{

    background:#0F172A;
    color:white;
}

/* CONTENT */

.content{
    padding:45px;
}

.heading{

    margin-bottom:35px;
}

.heading h1{

    font-size:42px;
    color:#0F172A;

    margin-bottom:12px;
}

.heading p{

    font-size:18px;
    color:#64748B;
}

/* GRID */

.exam-grid{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(320px,1fr));

    gap:28px;
}

/* CARD */

.exam-card{

    background:
    rgba(255,255,255,0.80);

    backdrop-filter:blur(10px);

    border-radius:24px;

    padding:30px;

    box-shadow:
    0 10px 30px rgba(0,0,0,0.08);

    transition:0.4s;

    border:1px solid rgba(255,255,255,0.3);

    position:relative;

    overflow:hidden;
}

.exam-card::before{

    content:"";

    position:absolute;

    width:180px;
    height:180px;

    background:
    rgba(255,255,255,0.18);

    border-radius:50%;

    top:-60px;
    right:-60px;
}

.exam-card:hover{

    transform:
    translateY(-10px);

    box-shadow:
    0 20px 45px rgba(0,0,0,0.12);
}

.exam-card h3{

    font-size:28px;
    color:#0F172A;

    margin-bottom:16px;

    position:relative;
    z-index:2;
}

.exam-card p{

    color:#64748B;

    margin-bottom:25px;

    font-size:17px;

    position:relative;
    z-index:2;
}

/* BUTTON */

.btn{

    display:inline-block;

    padding:14px 26px;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    text-decoration:none;

    border-radius:14px;

    font-weight:600;

    transition:0.3s;

    position:relative;
    z-index:2;
}

.btn:hover{

    transform:scale(1.05);

    box-shadow:
    0 10px 20px rgba(17,153,142,0.35);
}

/* RESPONSIVE */

@media(max-width:900px){

    .sidebar{

        left:-260px;
    }

    .main{

        margin-left:0;
    }
}

@media(max-width:768px){

    .navbar{

        padding:18px 20px;

        flex-direction:column;

        gap:15px;
    }

    .content{
        padding:25px;
    }

    .heading h1{
        font-size:32px;
    }

    .exam-grid{

        grid-template-columns:1fr;
    }
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar"
id="sidebar">

    <div class="logo-side">
        🎓 ExamPortal
    </div>

    <div class="menu">

        <a href="#">
            🏠 Dashboard
        </a>

        <a href="#">
            📝 Exams
        </a>

        <a href="#">
            📊 Results
        </a>

        <a href="#">
            🏆 Leaderboard
        </a>

        <a href="../settings">
    ⚙ Settings
</a>

        <a href="../logout">
            🚪 Logout
        </a>

    </div>

</div>

<!-- MAIN -->

<div class="main"
id="main">

<div class="navbar">

    <div class="left-nav">

        <button class="menu-btn"
                onclick="toggleMenu()">

            ☰

        </button>

        <div class="logo">
            🎓 ExamPortal
        </div>

    </div>

    <div class="user-section">

        <div class="welcome">
            Welcome, <%= user.getName() %>
        </div>

        <a href="../logout"
           class="logout-btn">

           Logout

        </a>

    </div>

</div>

<div class="content">

    <div class="heading">

        <h1>Available Exams</h1>

        <p>
            Choose your exam and test your skills 🚀
        </p>

    </div>

    <div class="exam-grid">

        <div class="exam-card">

            <h3>📘 Data Structures</h3>

            <p>
                Duration: 5 Minutes
            </p>

            <a href="exam.jsp?examId=1"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>🌍 General Knowledge</h3>

            <p>
                Duration: 5 Minutes
            </p>

            <a href="exam.jsp?examId=2"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>🏛 History</h3>

            <p>
                Duration: 5 Minutes
            </p>

            <a href="exam.jsp?examId=3"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>🌎 Geography</h3>

            <p>
                Duration: 5 Minutes
            </p>

            <a href="exam.jsp?examId=4"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>💻 Computer</h3>

            <p>
                Duration: 5 Minutes
            </p>

            <a href="exam.jsp?examId=5"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>🧠 Mixed Aptitude</h3>

            <p>
                Duration: 15 Minutes
            </p>

            <a href="exam.jsp?examId=6"
               class="btn">

               Start Exam

            </a>

        </div>

        <div class="exam-card">

            <h3>☕ Java Programming</h3>

            <p>
                Duration: 30 Minutes
            </p>

            <a href="exam.jsp?examId=7"
               class="btn">

               Start Exam

            </a>

        </div>

    </div>

</div>

</div>

<script>

function toggleMenu(){

    document
    .getElementById("sidebar")
    .classList.toggle("hide");

    document
    .getElementById("main")
    .classList.toggle("full");
}

</script>

</body>

</html>