<%-- 
    Document   : t_courses
    Created on : 9 Jan 2026, 9:02:21 am
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.io.*,org.json.simple.*,org.json.simple.parser.*" %>
<%@include file="td_header.jsp" %>
<%@page import="java.sql.*" %>
<%
    response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    String name = (String) session.getAttribute("username");
    if (name == null) {
        response.sendRedirect("../login_page.jsp");
        return;
    }
%>
<body>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db", "root", "");
            String sql = "select * from users where email=?";
            PreparedStatement prt = con.prepareStatement(sql);
            prt.setString(1, name);
            ResultSet rst = prt.executeQuery();
            while (rst.next()) {
                String tname = rst.getString("name");
                int user_id = rst.getInt("user_id");
                String email = rst.getString("email");
                String contact = rst.getString("contact");
                String role = rst.getString("role");
                String date_joined = rst.getString("date_joined");
                String password = rst.getString("password");
    %>
    <div class="row bg-dark p-2 pe-3 min-vh-100 h-100">
        <div class="col-lg-2">
            <div class="td-profile text-center">
                <a><img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" alt="alt" class="img-fluid avatar-image-large"/></a>
                <p class="text-white pt-1"><%=tname%></p>
                <a class="custom-btn rounded p-2" href="profile.jsp">view profile</a>
            </div>
            <nav class="pt-3">
                    <ul class="nav flex-column ps-3">
                        <li class="nav-item py-1">
                            <a class="nav-link  text-white" href="t_dashboard.jsp">
                                <i class="bi bi-grid"></i>
                                <span>Dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="t_courses.jsp">
                                <i class="bi bi-mortarboard"></i>
                                <span>My courses</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="student.jsp">
                                <i class="bi bi-people"></i>
                                <span>students</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="result.jsp">
                                <i class="bi bi-bar-chart"></i>
                                <span>result</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="announcement.jsp">
                                <i class="bi bi-megaphone"></i>
                                <span>Announcement</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white " href="../logout.jsp">
                                <i class="bi bi-box-arrow-right"></i>
                                <span>logout</span>
                            </a>
                        </li>
                    </ul>
                </nav>
        </div>
        <%
            if ("POST".equalsIgnoreCase(request.getMethod())) {

                int tutorialId = Integer.parseInt(request.getParameter("tute_id"));
                int courseId = Integer.parseInt(request.getParameter("course_id"));
                String newTitle = request.getParameter("title");
                String newDescription = request.getParameter("description");

                String filePath = application.getRealPath("/") + "tutorials.json";

                JSONParser parser = new JSONParser();
                JSONArray tutorialList = (JSONArray) parser.parse(new FileReader(filePath));

                for (Object obj : tutorialList) {
                    JSONObject tut = (JSONObject) obj;

                    if (Long.parseLong(tut.get("id").toString()) == tutorialId) {
                        tut.put("title", newTitle);
                        tut.put("description", newDescription);
                        break;
                    }
                }

                FileWriter fw = new FileWriter(filePath);
                fw.write(tutorialList.toJSONString());
                fw.close();

                response.sendRedirect("course_detail.jsp?id=" + courseId);
                return;
            }
        %>
        <div class="col-lg-10 p-3 bg-white border rounded">
            <div class="container-fluid my-4">
                <div class="row g-4">
                    <%
                        int c_id = Integer.parseInt(request.getParameter("id"));
                        String sql2 = "select * from course where id=?";
                        PreparedStatement prt2 = con.prepareStatement(sql2);
                        prt2.setInt(1, c_id);
                        ResultSet rst2 = prt2.executeQuery();
                        while (rst2.next()) {

                            String title = rst2.getString("name");
                            String des = rst2.getString("description");
                            String course_type = rst2.getString("course_type");
                            int prize = rst2.getInt("prize");
                            String img = rst2.getString("image");
                            String date = rst2.getString("created_date");


                    %>
                    <div class="col-lg-3">
                        <div class="card shadow border-0 rounded-4 p-3 h-100">
                            <h5 class="fw-bold mb-4">Course Panel</h5>

                            <div class="d-grid gap-3">
                                <a href="add_tutorial.jsp?id=<%=c_id%>" class="btn btn-primary rounded text-center">+ Add Tutorial</a>
                                <a class="btn btn-success rounded" data-bs-toggle="modal" data-bs-target="#generate_exam">+ Add Test</a>
                                <a href="add_quize.jsp?id=<%=c_id%>" class="btn btn-warning rounded text-white">+ Add Quiz</a>
                            </div>

                            <hr>

                            <ul class="nav flex-column nav-pills gap-2">
                                <li class="nav-item">
                                    <a class="nav-link active rounded-pill" data-bs-toggle="tab" data-bs-target="#overview" type="button" role="tab" href="#overview">Overview</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#tutorials" type="button" role="tab" href="#tutorials">Tutorials</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#test" type="button" role="tab" href="#">Tests</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#quize" type="button" role="tab" href="#">Quizzes</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link rounded-pill" data-bs-toggle="tab" data-bs-target="#smaterial" type="button" role="tab" href="#">Study material</a>
                                </li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-9">
                        <div class="card border-0 shadow rounded-4 mb-4">
                            <div class="card-body">
                                <div>
                                    <h3 class="fw-bold mb-1"><%=title%></h3>
                                    <p class="text-muted mb-0">Created on <%=date%> | 320 Students Enrolled</p>
                                </div>
                            </div>
                        </div>


                        <div class="row g-3 mb-4">
                            <div class="col-md-4">
                                <div class="card text-center border-0 shadow rounded-4 p-3">
                                    <h4 class="fw-bold ">24</h4>
                                    <small class="text-muted">Total Tutorials</small>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card text-center border-0 shadow rounded-4 p-3">
                                    <h4 class="fw-bold ">6</h4>
                                    <small class="text-muted">Total Tests</small>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card text-center border-0 shadow rounded-4 p-3">
                                    <h4 class="fw-bold ">12</h4>
                                    <small class="text-muted">Total Quizzes</small>
                                </div>
                            </div>
                        </div>
                        <div class="tab-content">
                            <div class="tab-pane fade-show active" id="overview">
                                <div class="card border-0 shadow rounded-4" id="overview"> 
                                    <div class="card-body">
                                        <h5 class="fw-bold mb-3">Recent Activities</h5>

                                        <div class="table-responsive">
                                            <table class="table align-middle">
                                                <thead class="table-light">
                                                    <tr>
                                                        <th>Title</th>
                                                        <th>Type</th>
                                                        <th>Date</th>
                                                        <th>Status</th>
                                                        <th>Action</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td>Introduction to OOP</td>
                                                        <td><span class="badge bg-primary">Tutorial</span></td>
                                                        <td>14 Feb 2026</td>
                                                        <td><span class="badge bg-success">Published</span></td>
                                                        <td>
                                                            <a href="#" class="btn btn-sm btn-outline-secondary">Edit</a>
                                                            <a href="#" class="btn btn-sm btn-outline-danger">Delete</a>
                                                        </td>
                                                    </tr>

                                                    <tr>
                                                        <td>Midterm Assessment</td>
                                                        <td><span class="badge bg-success">Test</span></td>
                                                        <td>10 Feb 2026</td>
                                                        <td><span class="badge bg-warning text-dark">Draft</span></td>
                                                        <td>
                                                            <a href="#" class="btn btn-sm btn-outline-secondary">Edit</a>
                                                            <a href="#" class="btn btn-sm btn-outline-danger">Delete</a>
                                                        </td>
                                                    </tr>

                                                    <tr>
                                                        <td>Java Basics Quiz</td>
                                                        <td><span class="badge bg-warning text-dark">Quiz</span></td>
                                                        <td>08 Feb 2026</td>
                                                        <td><span class="badge bg-success">Published</span></td>
                                                        <td>
                                                            <a href="#" class="btn btn-sm btn-outline-secondary">Edit</a>
                                                            <a href="#" class="btn btn-sm btn-outline-danger">Delete</a>
                                                        </td>
                                                    </tr>

                                                </tbody>
                                            </table>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <div class="tab-pane" id="tutorials">
                                <div class="card border-0 shadow rounded-4 my-2" >
                                    <div class="card-body">
                                        <h5 class="fw-bold mb-3">Tutorials</h5>
                                        <table class="table table-bordered table-hover text-center">
                                            <thead class="table-dark">
                                                <tr>
                                                    <th>#</th>
                                                    <th>Tutorial Title</th>
                                                    <th>Subject</th>
                                                    <th>updated date</th>
                                                    <th>view</th>
                                                    <th>update</th>
                                                </tr>
                                            </thead>
                                            <%

                                                if (c_id == 0) {
                                                    out.println("<h3 style='color:red'>Course ID Missing!</h3>");
                                                    return;
                                                }

                                                String filePath = application.getRealPath("/") + "tutorials.json";
                                                File file = new File(filePath);

                                                JSONArray tutorialList = new JSONArray();

                                                if (file.exists()) {
                                                    try {
                                                        JSONParser parser = new JSONParser();
                                                        tutorialList = (JSONArray) parser.parse(new FileReader(file));
                                                    } catch (Exception e) {
                                                        out.println("<h3 style='color:red'>Error Reading JSON File</h3>");
                                                    }
                                                } else {
                                                    out.println("<h3 style='color:red'>tutorials.json File Not Found!</h3>");
                                                }
                                            %>
                                            <tbody>

                                                <%
                                                    boolean hasTutorial = false;

                                                    for (Object obj : tutorialList) {
                                                        JSONObject tut = (JSONObject) obj;

                                                        if (tut.get("course_id") != null
                                                                && tut.get("course_id").toString().equals(String.valueOf(c_id))) {

                                                            hasTutorial = true;
                                                %>
                                                <tr>
                                                    <td><%= tut.get("id")%></td>
                                                    <td><%= tut.get("title")%></td>
                                                    <td><%=title%></td>
                                                    <td>15 Feb 2026</td>
                                                    <td>
                                                        <a class="btn btn-sm btn-primary" href="../student_dashboard/tutorial.jsp?course_id=<%=c_id%>&id=<%=tut.get("id")%>">View</a>
                                                    </td>
                                                    <td>
                                                        <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#tuto<%=tut.get("id")%>">update</button>
                                                    </td>
                                                </tr>


                                            </tbody>
                                            <div class="modal fade" id="tuto<%=tut.get("id")%>">
                                                <div class="modal-dialog">
                                                    <div class="modal-content">
                                                        <div class="modal-header">
                                                            <h1><%= tut.get("id")%></h1>
                                                            <button class="btn btn-close" data-bs-dismiss="modal" type="close"></button>
                                                        </div>
                                                        <div class="modal-body">
                                                            <form method="post" class="p-4 rounded bg-light">
                                                                <input type="hidden" name="course_id" value="<%=c_id%>">
                                                                <input type="hidden" name="tute_id" value="<%= tut.get("id")%>">
                                                                <div class="mb-3">
                                                                    <label class="form-label">Tutorial Title</label>
                                                                    <input type="text" name="title" value="<%= tut.get("title")%>" class="form-control" required>
                                                                </div>
                                                                <div class="mb-3">
                                                                    <label class="form-label">Description</label>
                                                                    <textarea name="description" class="form-control" rows="5" required><%= tut.get("description")%></textarea>
                                                                </div>
                                                                <div class="text-center">
                                                                    <button type="submit" class="btn btn-primary px-4" >
                                                                        Add Tutorial
                                                                    </button>
                                                                </div>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <%
                                                    }
                                                }

                                                if (!hasTutorial) {
                                                    out.println("<li>No Tutorials Found</li>");
                                                }
                                            %>
                                        </table>



                                    </div>
                                </div>     
                            </div>
                            <div class="tab-pane" id="test">

                                <div class="card border-0 shadow rounded-4 my-2">
                                    <div class="card-body">
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <h5 class="fw-bold">Created Tests</h5>
                                            <a href="" class="btn btn-success btn-sm" data-bs-toggle="modal" data-bs-target="#generate_exam">
                                                + Create New Test
                                            </a>
                                        </div>
                                        <div class="modal fade" id="generate_exam" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-hidden="true" aria-labelledby="user_info">
                                            <div class="modal-dialog modal-lg modal-dialog-centered">
                                                <div class="modal-content">
                                                    <div class="modal-header">
                                                        <h3 class="fw-bold mb-1 text-center">Create New Test</h3>
                                                        <button class="btn btn-close" type="close" data-bs-dismiss="modal"></button>
                                                    </div>
                                                    <div class="modal-body">
                                                        <div class="">
                                                            <div class="card-body">
                                                                <form method="post" action="${pageContext.request.contextPath}/add_test">
                                                                    <div class="row g-3"> 
                                                                        <input type="hidden" name="course_id" value="<%=c_id%>">
                                                                        <input type="hidden" name="t_id" value="<%= user_id%>">
                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Test Topic</label>
                                                                            <input type="text" name="topic" id="topic" class="form-control" placeholder="Enter Test Topic" required>
                                                                        </div>

                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Duration (Minutes)</label>
                                                                            <input type="number" name="duration" id="duration" class="form-control" placeholder="Enter Duration" required>
                                                                        </div>

                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Total Marks</label>
                                                                            <input type="number" name="total_marks" id="marks" class="form-control" placeholder="Enter Total Marks" required>
                                                                        </div>

                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Exam Type</label>
                                                                            <select id="examType" name="exam_type" class="form-select">
                                                                                <option value="MCQ">MCQ</option>
                                                                                <option value="Practice">Practice</option>
                                                                                <option value="Final Exam">Final Exam</option>
                                                                            </select>
                                                                        </div>
                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Test Date</label>
                                                                            <input type="date" name="test_date" id="test_date" class="form-control" placeholder="Enter Total Marks" required>
                                                                        </div>
                                                                        <div class="col-md-6">
                                                                            <label class="form-label">Number of Questions (Max 25)</label>
                                                                            <input type="number" 
                                                                                   class="form-control" 
                                                                                   placeholder="Enter Number of Questions"
                                                                                   max="25"
                                                                                   min="1"
                                                                                   id="q_count"
                                                                                   name="q_count"
                                                                                   required>
                                                                        </div>

                                                                        <div class="col-12 text-center mt-3">
                                                                            <button type="button" class="btn btn-success px-4"
                                                                                    onclick="generateQuestions()">
                                                                                Create
                                                                            </button>
                                                                        </div>

                                                                    </div>

                                                                    <div id="questionSection" class="mt-5">

                                                                    </div>
                                                                    <div class="d-none text-end" id="submit_btn">
                                                                        <button class="custom-btn rounded">Create Test</button>
                                                                    </div>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <script>
                                            function generateQuestions() {
                                                var q_count = parseInt(document.getElementById("q_count").value);
                                                var q_section = document.getElementById("questionSection");
                                                var submit_btn = document.getElementById("submit_btn");
                                                q_section.innerHTML = "";

                                                if (isNaN(q_count) || q_count < 1 || q_count > 25) {
                                                    alert("Please enter number between 1 and 25");
                                                    return;
                                                }

                                                for (let i = 1; i <= q_count; i++) {
                                                    q_section.innerHTML += `
                                <div class="card shadow-sm mb-4">
                                    <div class="card-body">
                                        <h5 class="fw-bold mb-3">Question ${i}</h5>

                                        <div class="mb-3">
                                            <label class="form-label">Question Text</label>
                                            <input type="text" class="form-control" 
                                                   name="question[]" 
                                                   placeholder="Enter question ${i}" required>
                                        </div>

                                        <div class="row g-2">
                                            <div class="col-md-6">
                                                <input type="text" class="form-control" name="optionA[]" placeholder="Option A" required>
                                            </div>
                                            <div class="col-md-6">
                                                <input type="text" class="form-control" name="optionB[]" placeholder="Option B" required>
                                            </div>
                                            <div class="col-md-6">
                                                <input type="text" class="form-control" name="optionC[]" placeholder="Option C" required>
                                            </div>
                                            <div class="col-md-6">
                                                <input type="text" class="form-control" name="optionD[]" placeholder="Option D" required>
                                            </div>
                                        </div>

                                        <div class="mt-3">
                                            <label class="form-label">Correct Answer</label>
                                            <select class="form-select" name="correctAnswer[]">
                                                <option value="1">Option A</option>
                                                <option value="2">Option B</option>
                                                <option value="3">Option C</option>
                                                <option value="4">Option D</option>
                                            </select>
                                        </div>

                                    </div>
                                </div>`;
                                                    submit_btn.classList.remove("d-none");
                                                }
                                            }
                                        </script>
                                        <table class="table table-bordered table-hover text-center align-middle">
                                            <thead class="table-dark">

                                                <tr>
                                                    <th>#</th>
                                                    <th>Test Title</th>
                                                    <th>Total Marks</th>
                                                    <th>Duration (Min)</th>
                                                    <th>Exam Date</th>                                                                
                                                    <th>Actions</th>
                                                </tr>
                                            </thead>

                                            <tbody>
                                                <%
                                                    String sql3 = "select * from test where course_id=?";
                                                    PreparedStatement prt3 = con.prepareStatement(sql3);
                                                    prt3.setInt(1, c_id);
                                                    ResultSet rst3 = prt3.executeQuery();
                                                    while (rst3.next()) {
                                                        String topic = rst3.getString("topic");
                                                        String duration = rst3.getString("duration");
                                                        int total_marks = rst3.getInt("total_marks");
                                                        int tid = rst3.getInt("test_id");
                                                        String edate = rst3.getString("date");
                                                %>

                                                <tr>
                                                    <td><%=tid%></td>
                                                    <td><%=topic%></td>
                                                    <td><%=total_marks%></td>
                                                    <td><%=duration%></td>
                                                    <td><%=date%></td>

                                                    <td>
                                                        <button class="btn btn-sm btn-primary">view</button>

                                                    </td>
                                                </tr>
                                                <%
                                                    }
                                                %>

                                            </tbody>
                                        </table>
                                    </div>
                                </div>



                            </div>
                            <div class="tab-pane" id="quize">

<div class="card border-0 shadow rounded-4 my-2">
<div class="card-body">

<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 class="fw-bold">Uploaded Quizzes</h5>
    <button class="btn btn-warning text-white btn-sm"
            data-bs-toggle="modal"
            data-bs-target="#addQuizModal">
        + Add Quiz
    </button>
</div>

<table class="table table-bordered table-hover text-center align-middle">
    <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Tutorial ID</th>
            <th>Question</th>
            <th>Correct Option</th>
            <th>Date</th>
            <th>Action</th>
        </tr>
    </thead>

    <tbody>

<%
String quizSql = "SELECT * FROM quiz WHERE course_id=?";
PreparedStatement quizStmt = con.prepareStatement(quizSql);
quizStmt.setInt(1, c_id);
ResultSet quizRs = quizStmt.executeQuery();

boolean hasQuiz = false;

while(quizRs.next()){
    hasQuiz = true;
%>

<tr>
    <td><%= quizRs.getInt("quiz_id") %></td>
    <td><%= quizRs.getInt("tutorial_id") %></td>
    <td><%= quizRs.getString("question") %></td>
    <td>Option <%= quizRs.getInt("correct_option") %></td>
    <td><%= quizRs.getString("created_date") %></td>
    <td>
        <a href="delete_quiz?id=<%=quizRs.getInt("quiz_id")%>&course_id=<%=c_id%>"
           class="btn btn-sm btn-danger">
           Delete
        </a>
    </td>
</tr>

<%
}

if(!hasQuiz){
%>
<tr>
    <td colspan="6" class="text-danger">No Quiz Found For This Course</td>
</tr>
<%
}
%>

    </tbody>
</table>

</div>
</div>
<div class="modal fade" id="addQuizModal">
<div class="modal-dialog modal-lg">
<div class="modal-content">

<div class="modal-header">
    <h5>Add Quiz Question</h5>
    <button class="btn btn-close" data-bs-dismiss="modal"></button>
</div>

<div class="modal-body">

<form action="${pageContext.request.contextPath}/add_quize" method="post">

<input type="hidden" name="course_id" value="<%=c_id%>">

<div class="mb-3">
<label>Select Tutorial</label>
<select name="tutorial_id" class="form-select" required>

<option value="">-- Select Tutorial --</option>

<%
for (Object obj : tutorialList) {
    JSONObject tut = (JSONObject) obj;

    if (tut.get("course_id") != null &&
        tut.get("course_id").toString().equals(String.valueOf(c_id))) {
%>
<option value="<%= tut.get("id")%>">
    <%= tut.get("title")%>
</option>
<%
    }
}
%>

</select>
</div>

<div class="mb-3">
<label>Question</label>
<textarea name="question" class="form-control" required></textarea>
</div>

<div class="row">
<div class="col-md-6 mb-3">
<input type="text" name="option1" class="form-control" placeholder="Option 1" required>
</div>
<div class="col-md-6 mb-3">
<input type="text" name="option2" class="form-control" placeholder="Option 2" required>
</div>
<div class="col-md-6 mb-3">
<input type="text" name="option3" class="form-control" placeholder="Option 3" required>
</div>
<div class="col-md-6 mb-3">
<input type="text" name="option4" class="form-control" placeholder="Option 4" required>
</div>
</div>

<div class="mb-3">
<label>Correct Option</label>
<select name="correct_option" class="form-select" required>
<option value="1">Option 1</option>
<option value="2">Option 2</option>
<option value="3">Option 3</option>
<option value="4">Option 4</option>
</select>
</div>

<button class="btn btn-success w-100">Save Quiz</button>

</form>

</div>
</div>
</div>
</div>
</div>
                        <div class="tab-pane" id="smaterial">
                            <div class="card border-0 shadow rounded-4 my-2">
                                <div class="card-body">

                                    
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <h5 class="fw-bold">Study Materials</h5>

                                
                                        <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#materialModal">
                                            + Add Material
                                        </button>
                                    </div>

                                    
                                    <div class="table-responsive">
                                        <table class="table table-bordered table-hover text-center align-middle">
                                            <thead class="table-dark">
                                                <tr>
                                                    <th>ID</th>
                                                    <th>Course</th>
                                                    <th>Title</th>
                                                    <th>Type</th>
                                                    <th>File</th>
                                                    <th>Upload Date</th>
                                                    
                                                </tr>
                                            </thead>
                                            <tbody>
                                            <%
                                                try {

                                                    String sql5 = "SELECT * FROM study_material WHERE course=? ORDER BY id DESC";
                                                    PreparedStatement ps = con.prepareStatement(sql5);
                                                    ps.setInt(1, c_id);   

                                                    ResultSet rs = ps.executeQuery();

                                                    while (rs.next()) {
                                            %>

                                            <tr>
                                                <td><%= rs.getInt("id") %></td>

                                                <td><%= rs.getInt("course") %></td>

                                                <td><%= rs.getString("title") %></td>

                                                <td><%= rs.getString("type") %></td>

                                                <td>
                                                    <a href="uploads/<%= rs.getString("file_name") %>" 
                                                       target="_blank" 
                                                       class="btn btn-sm btn-primary">
                                                       View
                                                    </a>
                                                </td>

                                                <td><%= rs.getTimestamp("upload_date") %></td>

                                                
                                            </tr>

                                            <%
                                                    }

                                                   

                                                } catch (Exception e) {
                                                    e.printStackTrace();
                                                }
                                            %>
                                            </tbody>
                                        </table>
                                    </div>

                                </div>
                            </div>
                        </div>
                                                        
                                        <div class="modal fade" id="materialModal" tabindex="-1">
                                                <div class="modal-dialog modal-lg">
                                                    <div class="modal-content">

                                                        <div class="modal-header bg-success text-white">
                                                            <h5 class="modal-title text-white">Upload Study Material</h5>
                                                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                                        </div>

                                                        <div class="modal-body">

                                                            <form action="${pageContext.request.contextPath}/upload_study_material" method="post" enctype="multipart/form-data">

                                                                <div class="mb-3">
                                                                    <input type="hidden" name="course" value="<%=c_id%>"
                                                                    
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label">Material Title</label>
                                                                    <input type="text" class="form-control" name="title" required>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label">Description</label>
                                                                    <textarea class="form-control" name="description" rows="3"></textarea>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label">Material Type</label>
                                                                    <select class="form-select" name="type" required>
                                                                        <option selected disabled>Select Type</option>
                                                                        <option>Notes (PDF)</option>
                                                                        <option>Video</option>
                                                                        <option>Assignment</option>
                                                                        <option>Presentation (PPT)</option>
                                                                        <option>Other</option>
                                                                    </select>
                                                                </div>

                                                                <div class="mb-3">
                                                                    <label class="form-label">Upload File</label>
                                                                    <input type="file" class="form-control" enctype="multipart/form-data" name="file" required>
                                                                </div>

                                                                <div class="text-end">
                                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                                                    <button type="submit" class="btn btn-success">Upload</button>
                                                                </div>

                                                            </form>

                                                        </div>

                                                    </div>
                                                </div>
                                            </div>

                    </div>
                </div>

            </div>
        </div>

        <% }
        %>
    </div>
</div>
<%
        }
    } catch (Exception e) {
        PrintWriter pw = response.getWriter();
        pw.println(e.getMessage());
    }
%>
</body>