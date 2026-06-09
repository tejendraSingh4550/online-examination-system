
<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="models.Result" %>
<%@ page import="models.User" %>

<%

User user =
(User) session.getAttribute("user");

if(user == null){

    response.sendRedirect("../login.jsp");
    return;
}

List<Result> results =
(List<Result>) request.getAttribute("results");

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>My Results</title>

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

.welcome{

    color:white;

    font-size:16px;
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

    padding:40px;
}

.heading{

    margin-bottom:28px;
}

.heading h1{

    font-size:38px;

    color:#0F172A;

    margin-bottom:10px;
}

.heading p{

    color:#64748B;

    font-size:16px;
}

/* TABLE */

.table-box{

    background:white;

    border-radius:24px;

    padding:28px;

    box-shadow:
    0 10px 30px rgba(0,0,0,0.08);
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

    font-size:15px;
}

td{

    padding:16px;

    border-bottom:
    1px solid #E2E8F0;

    color:#334155;

    font-size:14px;
}

tr:hover{

    background:#F8FAFC;
}

/* SCORE */

.score{

    display:inline-block;

    padding:7px 14px;

    border-radius:20px;

    background:#DCFCE7;

    color:#15803D;

    font-weight:700;
}

/* EMPTY */

.empty{

    text-align:center;

    padding:35px;

    color:#64748B;

    font-size:16px;
}

/* BUTTON */

.back-btn{

    display:inline-block;

    margin-top:25px;

    padding:12px 22px;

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
}

.back-btn:hover{

    transform:scale(1.05);
}

/* MOBILE */

@media(max-width:768px){

    .navbar{

        flex-direction:column;

        gap:15px;
    }

    .content{

        padding:20px;
    }

    .heading h1{

        font-size:30px;
    }
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        🎓 ExamPortal
    </div>

    <div class="right">

        <div class="welcome">

            Welcome,
            <%= user.getName() %>

        </div>

        <a href="../logout"
           class="logout-btn">

           Logout

        </a>

    </div>

</div>

<div class="content">

    <div class="heading">

        <h1>
            📊 My Results
        </h1>

        <p>
            View all your exam performances here 🚀
        </p>

    </div>

    <div class="table-box">

        <div class="table-wrapper">

        <table>

            <tr>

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

                <td colspan="3"
                    class="empty">

                    No Results Found

                </td>

            </tr>

            <%

            }

            %>

        </table>

        </div>

        <a href="exams.jsp"
           class="back-btn">

           ← Back to Exams

        </a>

    </div>

</div>

</body>

</html>
