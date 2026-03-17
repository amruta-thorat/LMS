<%-- 
    Document   : t_courses
--%>

<%@page import="java.io.*"%>
<%@page import="java.sql.*"%>
<%@page import="org.json.simple.*"%>
<%@page import="org.json.simple.parser.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="td_header.jsp" %>

<%
    response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    String name = (String)session.getAttribute("username");
    if(name == null){
        response.sendRedirect("./login_page.jsp");
        return;
    }

    
    if("POST".equalsIgnoreCase(request.getMethod())) {

        String courseId = request.getParameter("course_id");
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        if(courseId != null && title != null && description != null) {

            String filePath = application.getRealPath("/") + "tutorials.json";

            JSONArray tutorialList;
            File file = new File(filePath);

            if(file.exists()) {
                JSONParser parser = new JSONParser();
                tutorialList = (JSONArray) parser.parse(new FileReader(file));
            } else {
                tutorialList = new JSONArray();
            }

            JSONObject tutorial = new JSONObject();
            tutorial.put("id", tutorialList.size() + 1);
            tutorial.put("course_id", courseId);
            tutorial.put("title", title);
            tutorial.put("description", description);

            tutorialList.add(tutorial);

            FileWriter fw = new FileWriter(filePath);
            fw.write(tutorialList.toJSONString());
            fw.close();

            response.sendRedirect("../student_dashboard/tutorial.jsp?course_id=" + courseId);
            return;
        }
    }
%>

<body>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");

        String sql = "select * from users where email=?";
        PreparedStatement prt = con.prepareStatement(sql);
        prt.setString(1, name);
        ResultSet rst = prt.executeQuery();

        while(rst.next()){

            String tname = rst.getString("name");
            int c_id = Integer.parseInt(request.getParameter("id"));
            String sql2 = "select * from course where id=?";
            PreparedStatement prt2 = con.prepareStatement(sql2);
            prt2.setInt(1, c_id);
            ResultSet rst2 = prt2.executeQuery();

            while(rst2.next()){
%>
<div class="row bg-dark p-2 pe-3 min-vh-100 h-100">
            <div class="col-lg-2 bg-dark">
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
    <div class="col-lg-10 p-3 bg-white border rounded">
               <div class="container-fluid my-4">
                <div class="row g-4">
                    <div class="col-lg-3">
                    <div class="card shadow border-0 rounded-4 p-3 h-100">
                      <h5 class="fw-bold mb-4">Course Panel</h5>

                      <div class="d-grid gap-3">
                          <a href="add_tutorial.jsp?id=<%=c_id%>" class="btn btn-primary rounded text-center">+ Add Tutorial</a>
                          <a href="add_test.jsp?id=<%=c_id%>" class="btn btn-success rounded">+ Add Test</a>
                          <a href="add_quize.jsp?id=<%=c_id%>" class="btn btn-warning rounded text-white">+ Add Quiz</a>
                      </div>

                      <hr>

                      <ul class="nav flex-column nav-pills gap-2">
                        <li class="nav-item">
                            <a class="nav-link rounded-pill" href="course_detail.jsp?id=<%=c_id%>">Overview</a>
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
                        
                      </ul>
                    </div>
                  </div>
                      
            <div class="col-lg-9">
                <div class="card">
                    <h5 class="text-dark p-3 text-center">Add New Tutorial</h5>                  
                    <form method="post" class="p-4 shadow rounded bg-light">                      
                        <input type="hidden" name="course_id" value="<%=c_id%>">
                        <div class="mb-3">
                            <label class="form-label">Tutorial Title</label>
                            <input type="text" name="title" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="5" required></textarea>
                        </div>
                        <div class="text-center">
                            <button type="submit" class="btn btn-primary px-4">
                                Add Tutorial
                            </button>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>
<%
            }
        }
        con.close();
    } catch(Exception e){
        out.println(e.getMessage());
    }
%>

</body>