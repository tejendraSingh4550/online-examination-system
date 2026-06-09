<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="models.Question" %>
<%@ page import="dao.ExamDAO" %>
<%@ page import="models.User" %>

<%

    User user =
    (User) session.getAttribute("user");

    if(user == null){

        response.sendRedirect("../login.jsp");
        return;
    }

    int examId =
    Integer.parseInt(
    request.getParameter("examId"));

    ExamDAO dao = new ExamDAO();

    List<Question> questions =
    dao.getQuestionsByExamId(examId);

    int duration =
    dao.getExamDuration(examId);

%>

<!DOCTYPE html>
<html>

<head>

<title>Online Exam</title>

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

html{
    scroll-behavior:smooth;
}

body{

    font-family:'Poppins',sans-serif;

    background:
    linear-gradient(
    135deg,
    #eef2ff,
    #f8fafc);

    padding:20px;
}

/* SCROLLBAR */

::-webkit-scrollbar{
    width:8px;
}

::-webkit-scrollbar-thumb{
    background:#11998e;
    border-radius:10px;
}

/* TOPBAR */

.topbar{

    width:100%;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    padding:16px 25px;

    border-radius:16px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    margin-bottom:20px;

    position:sticky;
    top:10px;

    z-index:1000;

    box-shadow:
    0 10px 25px rgba(0,0,0,0.12);
}

.topbar h2{

    font-size:24px;
    font-weight:700;
}

/* TIMER */

.timer{

    font-size:20px;
    font-weight:bold;

    background:white;
    color:#11998e;

    padding:10px 20px;

    border-radius:14px;

    box-shadow:
    0 6px 18px rgba(0,0,0,0.12);
}

/* MAIN CARD */

.card{

    background:
    rgba(255,255,255,0.82);

    backdrop-filter:blur(10px);

    padding:25px;

    border-radius:18px;

    width:850px;
    max-width:100%;

    margin:auto;

    box-shadow:
    0 18px 40px rgba(0,0,0,0.08);
}

/* QUESTION CARD */

.question{

    background:white;

    padding:20px;

    border-radius:16px;

    margin-bottom:18px;

    box-shadow:
    0 6px 18px rgba(0,0,0,0.06);

    transition:0.3s;
}

.question:hover{

    transform:translateY(-4px);

    box-shadow:
    0 14px 28px rgba(0,0,0,0.10);
}

.question-number{

    color:#11998e;

    font-size:14px;

    font-weight:600;

    margin-bottom:10px;
}

.question h3{

    margin-bottom:18px;

    color:#0F172A;

    font-size:21px;

    line-height:1.5;
}

/* OPTIONS */

.option{

    display:flex;
    align-items:flex-start;

    gap:10px;

    width:100%;

    margin-bottom:12px;

    padding:12px 15px;

    border-radius:12px;

    background:#F8FAFC;

    transition:0.3s;

    font-size:15px;

    border:2px solid transparent;

    cursor:pointer;

    line-height:1.5;
}

.option:hover{

    background:#ECFDF5;

    border-color:#38ef7d;

    transform:translateX(4px);
}

.option input{

    min-width:16px;
    min-height:16px;

    margin-top:3px;

    accent-color:#11998e;

    cursor:pointer;
}

/* SUBMIT BUTTON */

.submit-btn{

    width:100%;

    padding:14px;

    background:
    linear-gradient(
    135deg,
    #11998e,
    #38ef7d);

    color:white;

    border:none;

    border-radius:14px;

    cursor:pointer;

    font-size:16px;
    font-weight:600;

    transition:0.3s;

    margin-top:12px;
}

.submit-btn:hover{

    transform:scale(1.02);

    box-shadow:
    0 10px 20px rgba(17,153,142,0.35);
}

/* RESPONSIVE */

@media(max-width:768px){

    body{
        padding:16px;
    }

    .topbar{

        flex-direction:column;
        gap:16px;
    }

    .topbar h2{
        font-size:22px;
        text-align:center;
    }

    .timer{
        font-size:20px;
    }

    .card{
        padding:18px;
    }

    .question h3{
        font-size:18px;
    }

    .option{
        font-size:14px;
    }
}

</style>

</head>

<body>

<div class="topbar">

    <h2>
        🎓 Online Examination
    </h2>

    <div class="timer" id="timer">
        00:00
    </div>

</div>

<div class="card">

<form action="../submitExam"
      method="post"
      id="examForm">

<input type="hidden"
       name="examId"
       value="<%= examId %>">

<input type="hidden"
       name="studentId"
       value="<%= user.getId() %>">

<%

int count = 1;

for(Question q : questions){

%>

<div class="question">

<div class="question-number">
    Question <%= count++ %>
</div>

<h3>
<%= q.getQuestionText() %>
</h3>

<label class="option">

<input type="radio"
       name="q<%= q.getId() %>"
       value="A">

<span>
<%= q.getOptionA() %>
</span>

</label>

<label class="option">

<input type="radio"
       name="q<%= q.getId() %>"
       value="B">

<span>
<%= q.getOptionB() %>
</span>

</label>

<label class="option">

<input type="radio"
       name="q<%= q.getId() %>"
       value="C">

<span>
<%= q.getOptionC() %>
</span>

</label>

<label class="option">

<input type="radio"
       name="q<%= q.getId() %>"
       value="D">

<span>
<%= q.getOptionD() %>
</span>

</label>

</div>

<%

}

%>

<button type="submit"
        class="submit-btn">

    Submit Exam

</button>

</form>

</div>

<script>

let totalSeconds =
parseInt('<%= duration %>') * 60;

function updateTimer(){

    let minutes =
    Math.floor(totalSeconds / 60);

    let seconds =
    totalSeconds % 60;

    minutes =
    minutes < 10
    ? "0"+minutes
    : minutes;

    seconds =
    seconds < 10
    ? "0"+seconds
    : seconds;

    document
    .getElementById("timer")
    .innerHTML =
    minutes + ":" + seconds;

    if(totalSeconds <= 0){

        alert(
        "Time Over! Exam Submitted.");

        document
        .getElementById("examForm")
        .submit();
    }

    totalSeconds--;
}

setInterval(updateTimer,1000);

updateTimer();

</script>

</body>
</html>
