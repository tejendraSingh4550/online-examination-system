<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="models.User" %>

<%

    User user =
    (User) session.getAttribute("user");

    if(user == null){

        response.sendRedirect("../login.jsp");
        return;
    }

    int score =
    Integer.parseInt(
    request.getParameter("score"));

    int total =
    Integer.parseInt(
    request.getParameter("total"));

    int percent =
    (score * 100) / total;

    String grade = "";
    String status = "";
    String message = "";

    if(percent >= 90){

        grade = "A+";
        status = "PASS";
        message = "Outstanding Performance 🔥";

    }
    else if(percent >= 75){

        grade = "A";
        status = "PASS";
        message = "Excellent Work 🚀";

    }
    else if(percent >= 60){

        grade = "B";
        status = "PASS";
        message = "Very Good Performance 🎉";

    }
    else if(percent >= 40){

        grade = "C";
        status = "PASS";
        message = "Good Effort 👍";

    }
    else{

        grade = "F";
        status = "FAIL";
        message = "Keep Practicing 😔";
    }

%>

<!DOCTYPE html>
<html>

<head>

<title>Exam Result</title>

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

    padding:14px 28px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    box-shadow:
    0 8px 20px rgba(0,0,0,0.10);
}

.logo{

    color:white;

    font-size:22px;
    font-weight:700;
}

.logout-btn{

    background:white;
    color:#11998e;

    padding:9px 18px;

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
    align-items:center;

    padding:25px 18px;
}

/* RESULT CARD */

.result-card{

    width:390px;

    background:
    rgba(255,255,255,0.90);

    backdrop-filter:blur(12px);

    border-radius:24px;

    padding:28px 24px;

    text-align:center;

    box-shadow:
    0 18px 40px rgba(0,0,0,0.10);
}

/* SCORE CIRCLE */

.score-circle{

    width:120px;
    height:120px;

    border-radius:50%;

    margin:auto auto 22px;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;

    color:white;

    box-shadow:
    0 10px 25px rgba(17,153,142,0.35);
}

.score-circle h1{

    font-size:34px;
    font-weight:700;
}

.score-circle p{

    font-size:14px;
}

/* TITLE */

.result-title{

    font-size:20px;
    font-weight:700;

    color:#0F172A;

    margin-bottom:8px;
}

.result-sub{

    color:#64748B;

    font-size:14px;

    margin-bottom:18px;
}

/* STATUS */

.status{

    display:inline-block;

    padding:8px 18px;

    border-radius:30px;

    font-weight:700;

    margin-bottom:18px;

    font-size:13px;
}

.pass{

    background:#DCFCE7;
    color:#15803D;
}

.fail{

    background:#FEE2E2;
    color:#DC2626;
}

/* PROGRESS */

.progress{

    width:100%;

    height:12px;

    background:#E2E8F0;

    border-radius:30px;

    overflow:hidden;

    margin-bottom:22px;
}

.progress-bar{

    height:100%;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    transition:1s;
}

/* STATS */

.stats{

    display:grid;

    grid-template-columns:
    repeat(3,1fr);

    gap:10px;

    margin-bottom:22px;
}

.stat-box{

    padding:14px 8px;

    border-radius:14px;

    font-weight:600;
}

.stat-box h3{

    font-size:22px;

    margin-bottom:4px;
}

.correct{

    background:#DCFCE7;
    color:#15803D;
}

.wrong{

    background:#FEE2E2;
    color:#DC2626;
}

.total{

    background:#E2E8F0;
    color:#334155;
}

/* GRADE */

.grade-box{

    margin-bottom:22px;

    padding:14px;

    border-radius:16px;

    background:#F8FAFC;
}

.grade-box h2{

    font-size:34px;

    color:#11998e;
}

.grade-box p{

    color:#64748B;

    font-size:14px;
}

/* BUTTON */

.btn{

    display:inline-block;

    padding:12px 28px;

    border-radius:14px;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    text-decoration:none;

    font-weight:600;

    transition:0.3s;
}

.btn:hover{

    transform:scale(1.05);

    box-shadow:
    0 10px 20px rgba(17,153,142,0.35);
}

/* MOBILE */

@media(max-width:500px){

    .result-card{

        width:100%;
    }

    .stats{

        grid-template-columns:1fr;
    }
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        🎓 ExamPortal
    </div>

    <a href="../logout"
       class="logout-btn">

       Logout

    </a>

</div>

<div class="content">

    <div class="result-card">

        <div class="score-circle">

            <h1>
                <%= percent %>%
            </h1>

            <p>Score</p>

        </div>

        <div class="result-title">

            Hey <%= user.getName() %> 👋

        </div>

        <div class="result-sub">

            <%= message %>

        </div>

        <div class="status <%= status.equals("PASS") ? "pass" : "fail" %>">

            <%= status %>

        </div>

        <div class="progress">

            <div class="progress-bar"
                 id="progressBar">
            </div>

        </div>

        <div class="stats">

            <div class="stat-box correct">

                <h3>
                    <%= score %>
                </h3>

                Correct

            </div>

            <div class="stat-box wrong">

                <h3>
                    <%= total - score %>
                </h3>

                Wrong

            </div>

            <div class="stat-box total">

                <h3>
                    <%= total %>
                </h3>

                Total

            </div>

        </div>

        <div class="grade-box">

            <h2>
                <%= grade %>
            </h2>

            <p>
                Your Grade
            </p>

        </div>

        <a href="exams.jsp"
           class="btn">

           Back to Exams

        </a>

    </div>

</div>

<script>

document
.getElementById("progressBar")
.style.width =
"<%= percent %>%";

</script>

</body>

</html>
