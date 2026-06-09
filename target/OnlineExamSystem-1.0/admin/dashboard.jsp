<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="models.User" %>
<%@ page import="java.util.List" %>
<%@ page import="models.Result" %>

<%

User user =
(User) session.getAttribute("user");

if(user == null ||
!user.getRole().equals("admin")){

    response.sendRedirect("../login.jsp");
    return;
}

int totalStudents =
(Integer)request.getAttribute("totalStudents");

int totalExams =
(Integer)request.getAttribute("totalExams");

int totalAttempts =
(Integer)request.getAttribute("totalAttempts");

List<Result> results =
(List<Result>)request.getAttribute("results");

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>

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

    background:#F1F5F9;

    display:flex;

    min-height:100vh;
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
}

.sidebar.hide{

    left:-260px;
}

.logo{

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

    margin-left:260px;

    width:100%;

    padding:30px;

    transition:0.3s;
}

.main.full{

    margin-left:0;
}

/* TOPBAR */

.topbar{

    background:white;

    padding:20px 28px;

    border-radius:22px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    margin-bottom:28px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.05);
}

.left-top{

    display:flex;
    align-items:center;

    gap:18px;
}

.menu-btn{

    width:50px;
    height:50px;

    border-radius:50%;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    border:none;

    font-size:22px;

    cursor:pointer;

    transition:0.3s;
}

.menu-btn:hover{

    transform:rotate(90deg);
}

.topbar h1{

    font-size:30px;

    color:#0F172A;
}

.topbar p{

    color:#64748B;

    margin-top:5px;
}

.logout-btn{

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    padding:12px 20px;

    border-radius:14px;

    text-decoration:none;

    font-weight:600;

    transition:0.3s;
}

.logout-btn:hover{

    transform:scale(1.05);
}

/* CARDS */

.cards{

    display:grid;

    grid-template-columns:
    repeat(auto-fit,minmax(220px,1fr));

    gap:22px;

    margin-bottom:28px;
}

.card{

    background:white;

    padding:28px;

    border-radius:24px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.05);

    transition:0.3s;
}

.card:hover{

    transform:translateY(-8px);
}

.card h2{

    font-size:42px;

    color:#11998e;

    margin-bottom:10px;
}

.card p{

    color:#64748B;

    font-size:16px;
}

/* TOPPER */

.topper{

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    padding:28px;

    border-radius:24px;

    margin-bottom:28px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.08);
}

.topper h2{

    font-size:30px;

    margin-bottom:12px;
}

.topper p{

    font-size:18px;
}

/* TABLE */

.table-box{

    background:white;

    padding:28px;

    border-radius:24px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.05);
}

.table-title{

    display:flex;
    justify-content:space-between;
    align-items:center;

    margin-bottom:22px;
}

.table-title h2{

    color:#0F172A;

    font-size:28px;
}

.live{

    background:#DCFCE7;

    color:#15803D;

    padding:8px 15px;

    border-radius:20px;

    font-size:13px;

    font-weight:600;
}

.table-wrapper{

    overflow-x:auto;
}

table{

    width:100%;

    border-collapse:collapse;
}

th{

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    padding:16px;

    text-align:left;
}

td{

    padding:16px;

    border-bottom:
    1px solid #E2E8F0;
}

tr:hover{

    background:#F8FAFC;
}

.score{

    background:#DCFCE7;

    color:#15803D;

    padding:7px 14px;

    border-radius:20px;

    font-weight:700;
}

/* ACTIVITY */

.activity{

    background:white;

    padding:28px;

    border-radius:24px;

    margin-top:28px;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.05);
}

.activity h2{

    margin-bottom:20px;

    color:#0F172A;
}

.activity-item{

    padding:16px 0;

    border-bottom:
    1px solid #E2E8F0;

    color:#475569;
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

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar"
id="sidebar">

    <div class="logo">
        🎓 ExamPortal
    </div>

    <div class="menu">

        <a href="#">
            📊 Dashboard
        </a>

        <a href="#">
            📝 Exams
        </a>

        <a href="#">
            ❓ Questions
        </a>

        <a href="#">
            👨‍🎓 Students
        </a>

        <a href="#">
            🏆 Leaderboard
        </a>

        <a href="#">
            📈 Analytics
        </a>

        <a href="#">
            📑 Results
        </a>

        <a href="../logout">
            🚪 Logout
        </a>

    </div>

</div>

<!-- MAIN -->

<div class="main"
id="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <div class="left-top">

            <button class="menu-btn"
                    onclick="toggleMenu()">

                ☰

            </button>

            <div>

                <h1>
                    Dashboard
                </h1>

                <p>
                    Welcome back,
                    <%= user.getName() %>
                </p>

            </div>

        </div>

        <a href="../logout"
           class="logout-btn">

           Logout

        </a>

    </div>

    <!-- CARDS -->

    <div class="cards">

        <div class="card">

            <h2>
                <%= totalStudents %>
            </h2>

            <p>
                Total Students
            </p>

        </div>

        <div class="card">

            <h2>
                <%= totalExams %>
            </h2>

            <p>
                Total Exams
            </p>

        </div>

        <div class="card">

            <h2>
                <%= totalAttempts %>
            </h2>

            <p>
                Total Attempts
            </p>

        </div>

    </div>

    <!-- TOPPER -->

    <div class="topper">

        <h2>
            🏆 Top Performer
        </h2>

        <p>

            Student performance analytics
            and leaderboard overview.

        </p>

    </div>

    <!-- RESULTS -->

    <div class="table-box">

        <div class="table-title">

            <h2>
                📋 Recent Results
            </h2>

            <div class="live">
                ● Live Data
            </div>

        </div>

        <div class="table-wrapper">

        <table>

            <tr>

                <th>Student</th>

                <th>Exam</th>

                <th>Score</th>

                <th>Submitted At</th>

            </tr>

            <%

            if(results != null &&
            !results.isEmpty()){

                for(Result r : results){

            %>

            <tr>

                <td>
                    <%= r.getStudentName() %>
                </td>

                <td>
                    <%= r.getExamTitle() %>
                </td>

                <td>

                    <span class="score">

                        <%= r.getScore() %>

                    </span>

                </td>

                <td>

                    <%= r.getSubmittedAt() %>

                </td>

            </tr>

            <%

                }

            }
            else{

            %>

            <tr>

                <td colspan="4">

                    No Results Available

                </td>

            </tr>

            <%

            }

            %>

        </table>

        </div>

    </div>

    <!-- ACTIVITY -->

    <div class="activity">

        <h2>
            📈 Recent Activity
        </h2>

        <div class="activity-item">
            Student completed Java Programming Exam
        </div>

        <div class="activity-item">
            New exam attempt submitted
        </div>

        <div class="activity-item">
            Dashboard analytics updated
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
