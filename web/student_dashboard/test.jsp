<%@page import="org.json.simple.JSONObject"%>
<%@page import="org.json.simple.parser.JSONParser"%>
<%@page import="java.sql.*,java.io.*"%>
<%
/* ===== SESSION CHECK ===== */
Object sidObj = session.getAttribute("username");
if(sidObj == null){
    response.sendRedirect("../login.jsp"); // redirect if session expired
    return;
}
String studentId = sidObj.toString();

/* ===== AJAX SAVE ALL ANSWERS ===== */
String action = request.getParameter("action");
if("submitAllAnswers".equals(action)){

    String testId = request.getParameter("test_id");
    String answersJson = request.getParameter("answers"); // JSON string

    try{
        JSONParser parser = new JSONParser();
        JSONObject answers = (JSONObject) parser.parse(answersJson);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");

        String insertSql = "INSERT INTO st_test_result (qno, question, sltanswer, corctanswer, marks, testid, stid) VALUES (?,?,?,?,?,?,?)";
        PreparedStatement ps = con.prepareStatement(insertSql);

        for(Object keyObj : answers.keySet()){
            String key = (String) keyObj;
            JSONObject q = (JSONObject) answers.get(key);

            String qno = key;
            String question = (String) q.get("question");
            String selected = (String) q.get("selected");
            String correct = (String) q.get("correct");
            int marks = selected.equals(correct) ? 1 : 0;

            ps.setString(1, qno);
            ps.setString(2, question);
            ps.setString(3, selected);
            ps.setString(4, correct);
            ps.setInt(5, marks);
            ps.setString(6, testId);
            ps.setString(7, studentId);
            ps.addBatch();
        }

        ps.executeBatch();
        ps.close();
        con.close();

        out.print("success");

    } catch(Exception e){
        out.print("error: " + e.getMessage());
    }
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Online Exam Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        .exam-header { background: linear-gradient(to right, #1e3c72, #2a5298); color: white; padding: 10px 20px; }
        .question-box { display: none; }
        .active-question { display: block; }
    </style>
</head>
<body class="bg-light">

<%
int test_id=Integer.parseInt(request.getParameter("test_id"));
String url = "jdbc:mysql://localhost:3306/lms_db";
String dbUser = "root";
String dbPass = "";

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
int totalQuestions = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(url, dbUser, dbPass);

    String sql = "SELECT * FROM questions WHERE test_id=?";
    ps = con.prepareStatement(sql);
    ps.setInt(1, test_id);
    rs = ps.executeQuery();
%>

<div class="exam-header d-flex justify-content-between align-items-center">
    <h5 class="mb-0">Java Exam</h5>
    <div>Time Left: <span id="timer">29:59</span></div>
</div>

<div class="container-fluid px-4 mt-3">
<div class="row">

<div class="col-lg-9 h-auto">
<div class="card shadow h-100">
<div class="card-body">

<form id="examForm">
<%
int i=1;
while(rs.next()){
    String correct = rs.getString("answer");
%>
<div class="question-box <%= (i==1)?"active-question":"" %>" id="q<%=i%>" data-correct="<%=correct%>">
    <h6>Question No. <%=i%></h6>
    <hr>
    <p id="questionText<%=i%>"><%= rs.getString("question") %></p>

    <div class="form-check">
        <input class="form-check-input" type="radio" name="answer_<%=i%>" value="1" onchange="markAnswered(<%=i%>)">
        <label><%= rs.getString("option1") %></label>
    </div>
    <div class="form-check">
        <input class="form-check-input" type="radio" name="answer_<%=i%>" value="2" onchange="markAnswered(<%=i%>)">
        <label><%= rs.getString("option2") %></label>
    </div>
    <div class="form-check">
        <input class="form-check-input" type="radio" name="answer_<%=i%>" value="3" onchange="markAnswered(<%=i%>)">
        <label><%= rs.getString("option3") %></label>
    </div>
    <div class="form-check">
        <input class="form-check-input" type="radio" name="answer_<%=i%>" value="4" onchange="markAnswered(<%=i%>)">
        <label><%= rs.getString("option4") %></label>
    </div>
</div>
<%
i++;
}
totalQuestions = i-1;
%>

<br>
<div class="d-flex justify-content-between">
    <button type="button" class="btn btn-danger btn-sm" onclick="prevQuestion()">Back</button>
    <button type="button" id="nextBtn" class="btn btn-primary btn-sm" onclick="nextQuestion()">Next</button>
    <button type="button" id="submitBtn" class="btn btn-success btn-sm d-none" onclick="submitAllAnswers()">Submit Test</button>
</div>
</form>

</div>
</div>
</div>

<div class="col-lg-3">
<div class="card shadow">
    <div class="pb-2 p-3 text-center">
        <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="avatar-image-large" style="border:4px solid white;border-radius:100px;width:80px;height:80px;object-fit:cover;">
        <p class="fw-bold pt-2">Amruta Thorat</p>
    </div>
<div class="card-body">
<h6>Question Palette</h6>
<hr>
<div class="d-flex flex-wrap">
<%
for(int j=1;j<=totalQuestions;j++){
%>
<button type="button" onclick="goToQuestion(<%=j%>)" class="btn btn-outline-secondary btn-sm m-1" id="btn<%=j%>">
    <%=j%>
</button>
<%
}
%>
</div>
</div>
</div>
</div>

<%
} catch(Exception e){
    out.println(e.getMessage());
} finally {
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>
</div>
</div>

<script>
let current = 1;
let total = <%= totalQuestions %>;
let answers = {}; // store all selected answers

function showQuestion(num){
    document.querySelectorAll('.question-box').forEach(q => q.classList.remove('active-question'));
    document.getElementById('q'+num).classList.add('active-question');
}

function markAnswered(qNum){
    let box = document.getElementById('q'+qNum);
    let selected = document.querySelector('input[name="answer_'+qNum+'"]:checked');
    if(!selected) return;
    let correct = box.getAttribute("data-correct");
    let questionText = document.getElementById("questionText"+qNum).innerText;

    answers[qNum] = { question: questionText, selected: selected.value, correct: correct };

    // change palette color
    let btn = document.getElementById("btn"+qNum);
    btn.classList.remove("btn-outline-secondary");
    btn.classList.add("btn-success");
}

function nextQuestion(){ 
    if(current<total){ current++; showQuestion(current); } 
    if(current===total){ 
        document.getElementById("submitBtn").classList.remove("d-none"); 
        document.getElementById("nextBtn").classList.add("d-none"); 
    }
}

function prevQuestion(){ if(current>1){ current--; showQuestion(current); } }
function goToQuestion(num){ current=num; showQuestion(num); }

function submitAllAnswers(){
    Swal.fire({
        title: "Are you sure?",
        text: "Do you want to end the exam and submit all answers?",
        icon: "warning",
        showCancelButton: true,
        confirmButtonText: "Yes, Submit",
        cancelButtonText: "Cancel"
    }).then((result)=>{
        if(result.isConfirmed){
            let formData = new URLSearchParams();
            formData.append("action","submitAllAnswers");
            formData.append("test_id","<%=test_id%>");
            formData.append("answers", JSON.stringify(answers));

            fetch("test.jsp", { method: "POST", body: formData })
            .then(res=>res.text())
            .then(data=>{
                if(data.trim() === "success"){
                    Swal.fire({
                        title: "Thank You!",
                        text: "Your exam has been submitted successfully.",
                        icon: "success",
                        confirmButtonText: "OK"
                    }).then(()=>{ window.location.href="student_dashboard.jsp"; });
                } else {
                    Swal.fire("Error", "Could not save answers: "+data, "error");
                }
            })
            .catch(err=>{
                Swal.fire("Error", "Something went wrong: "+err, "error");
            });
        }
    });
}

// Timer auto-submit
let timeLeft = 29*60+59;
let timerElem = document.getElementById('timer');
let timerInterval = setInterval(()=>{
    let min=Math.floor(timeLeft/60);
    let sec=timeLeft%60;
    timerElem.textContent=min.toString().padStart(2,'0')+":"+sec.toString().padStart(2,'0');
    timeLeft--;
    if(timeLeft<0){
        clearInterval(timerInterval);
        submitAllAnswers();
    }
},1000);

</script>
</body>
</html>