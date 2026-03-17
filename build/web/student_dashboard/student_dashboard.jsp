<%-- 
    Document   : teacher_dashboard
    Created on : 4 Jan 2026, 7:07:34 pm
    Author     : Amruta05
--%>

<%@page import="java.io.PrintWriter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<jsp:include page="sd_header.jsp"/>
<%@ page import="java.io.*, java.util.*, org.json.simple.*, org.json.simple.parser.*" %>
<% 
    response.setHeader("cache-control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
    String name=(String)session.getAttribute("username");
    if(name==null){
    response.sendRedirect("../login_page.jsp");
    return;
}
    %>
<body>
    <% 
         try {
                          Class.forName("com.mysql.cj.jdbc.Driver");
                          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/lms_db","root","");
                          String sql="select * from users where email=?";
                          PreparedStatement prt=con.prepareStatement(sql);
                          prt.setString(1, name);
                          ResultSet rst=prt.executeQuery();
                          PrintWriter pw=response.getWriter();
                          while(rst.next()){
                          int s_id=rst.getInt("user_id");
                          String sname=rst.getString("name");
                          %>
                          
    <div class="container-fluid dashboard-page p-3 pe-4" style="background-color: #1F3C88; height: 100%">
        <div class="row min-vh-100 h-100">
            <div class="col-lg-2">
                <div class="pb-4 p-3 text-center">
                    <img src="../images/portrait-mature-smiling-authoress-sitting-desk.jpg" class="avatar-image-large" style="border: 4px solid var(--white-color);border-radius: 100px;width: 80px; height: 80px; object-fit: cover;">
                    <p class="text-white pt-2"><%=sname%></p>
                    <a class="btn btn-outline-light" href="profile.jsp">view profile</a>
                </div>
                       
                <nav class="nav ps-lg-3">
                    <ul class="nav flex-column ">
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="student_dashboard.jsp"> 
                                <i class="bi bi-grid-1x2-fill"></i> 
                                <span class="ps-2">dashboard</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="student_courses.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">All courses</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="leaderboard.jsp">
                                <i class="bi bi-trophy"></i>
                                <span class="ps-2">Leader board</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="all_test.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">test</span>
                            </a>
                        </li>
                       
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="practice.jsp">
                                <i class="bi bi-journal-bookmark"></i>
                                <span class="ps-2">practice</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white " href="result.jsp">
                                <i class="bi bi-clipboard-data"></i>
                                <span class="ps-2">results</span>
                            </a>
                        </li>
                       
                        <li class="nav-item">
                            <a class="nav-link text-white py-2" href="#">
                                <i class="bi bi-graph-up-arrow"></i>
                                <span class="ps-2">Your progress</span>
                            </a>
                        </li>
                        <li class="nav-item py-1">
                            <a class="nav-link text-white" href="../logout.jsp">
                                <i class="bi bi-box-arrow-right"></i>
                                <span>logout</span>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
            <div class="col-lg-10 bg-white rounded shadow dashboard-content" style="border-radius: var(--border-radius-large); ">
                <div class="row p-3">
                    <div class="col-6">
                        <h6 class="text-primary pt-2">Welcome back! Amruta</h6>
                    </div>
                    <div class="col-5">
                        <div class="search-box" style="position:relative;">
                            <input type="text" class="search-bar w-lg-50 w-100" id="course-search" placeholder="search here..." style="position:absolute; padding:8px 50px; border-radius: 10px">
                            <i class="bi bi-search" style="position:absolute; z-index: 2; top:10px; left: 26px"></i>
                        </div>
                    </div>
                    <div class="col-1 fs-4">
                        <a href="notification.jsp"><i class="bi bi-bell-fill"></i></a>
                    </div>
                </div>
                <hr>
               
                <div class="row">
                    <div class="col-lg-7 ps-lg-4 pt-2 ">
                        <h5 class="pb-3 ps-3">Your courses overview</h5>
                        <div class="course-overview-cards px-4 ">

<%
/* ---------------- LOAD JSON ONLY ONCE ---------------- */
String filePath = application.getRealPath("/") + "tutorials.json";
JSONParser parser = new JSONParser();
JSONArray tutorialList = new JSONArray();

try{
    tutorialList = (JSONArray) parser.parse(new FileReader(filePath));
}catch(Exception ex){
    out.println("Error reading tutorials.json");
}

/* ---------------- GET ENROLLED COURSES ---------------- */
String sql2="select * from enrollment where student_id=?";
PreparedStatement prt2=con.prepareStatement(sql2);
prt2.setInt(1, s_id);
ResultSet rst2=prt2.executeQuery();

if(!rst2.isBeforeFirst()){
%>

    <div class="text-center py-2">
        <p>Not enrolled in any Course?</p>
        <a class="btn custom-btn rounded py-2 px-2"
           href="student_courses.jsp">
           Start your journey now! <i class="bi bi-star-fill"></i>
        </a>
    </div>

<%
}else{

while(rst2.next()){

    int c_id=rst2.getInt("course_id");

    /* -------- GET COURSE DETAILS -------- */
    String sql3="select * from course where id=?";
    PreparedStatement prt3=con.prepareStatement(sql3);
    prt3.setInt(1, c_id);
    ResultSet rst3=prt3.executeQuery();

    while(rst3.next()){

        String title=rst3.getString("name");
        String des=rst3.getString("description");
        String img=rst3.getString("image");

        /* -------- COUNT TOTAL TUTORIALS FROM JSON -------- */
        int totalTutorials = 0;

        for(Object obj : tutorialList){
            JSONObject tut = (JSONObject)obj;

            Object courseObj = tut.get("course_id");

if(courseObj != null){

    int jsonCourseId = Integer.parseInt(courseObj.toString());

    if(jsonCourseId == c_id){
        totalTutorials++;
    }
}

            
        }

        /* -------- COUNT COMPLETED TUTORIALS FROM DB -------- */
        PreparedStatement progressStmt = con.prepareStatement(
        "SELECT COUNT(*) FROM tutorial_progress WHERE student_id=? AND course_id=?");

        progressStmt.setInt(1, s_id);
        progressStmt.setInt(2, c_id);

        ResultSet progressRs = progressStmt.executeQuery();

        int completedTutorials = 0;

        if(progressRs.next()){
            completedTutorials = progressRs.getInt(1);
        }

        /* -------- CALCULATE PROGRESS -------- */
        int progress = 0;

        if(totalTutorials > 0){
            progress = (completedTutorials * 100) / totalTutorials;
        }

        /* -------- DYNAMIC COLOR -------- */
        String barColor = "#dc3545"; // red

        if(progress >= 70){
            barColor = "#198754"; // green
        }else if(progress >= 40){
            barColor = "#ffc107"; // yellow
        }
%>

        <!-- COURSE CARD -->
        <div class="course-card row shadow border rounded p-3 mb-3">
            
            <div class="col-4 p-3">
                <img src="../images/<%=img%>" class="img-fluid"/>
            </div>

            <div class="col-8">
                <b class="fs-5 pb-3"><%=title%></b>
                <p><%=des%></p>

                <!-- Progress Info -->
                <p class="small text-muted">
                    Completed: <%=completedTutorials%> / <%=totalTutorials%> Tutorials
                </p>

                <!-- Progress Bar -->
                <div class="d-flex justify-content-between align-items-center pb-2">
                    <div style="width:100%; border:1px solid #ccc; border-radius:20px; height:10px;">
                        <div style="height:100%;
                                    width:<%=progress%>%;
                                    background-color:<%=barColor%>;
                                    border-radius:20px;">
                        </div>
                    </div>
                    <span class="ms-2"><%=progress%>%</span>
                </div>

                <div class="d-flex justify-content-between">
                    <p>Keep learning 🚀</p>
                    <a class="custom-btn p-1"
                       href="tutorial.jsp?course_id=<%=c_id%>">
                       <i class="bi bi-arrow-right-circle-fill fs-4"></i>
                    </a>
                </div>
            </div>

        </div>

<%
    } // rst3
} // rst2
} // else
%>

</div>
                    </div>
                    <div class="col-lg-5 p-4">

                                        <div class="container mt-4">
                                        <h5 class="mb-3">Top Teachers</h5>

                                        <div class="row">

                                        <%
                                        try{


                                        String sql3 = "SELECT u.name, COUNT(c.id) AS total_courses FROM users u JOIN course c ON u.user_id=c.teacher_id WHERE u.role='teacher' GROUP BY u.user_id,u.name ORDER BY total_courses DESC LIMIT 5";

                                        PreparedStatement ps = con.prepareStatement(sql3);

                                        ResultSet rs = ps.executeQuery();

                                        while(rs.next()){

                                        String teacher = rs.getString("name");
                                        int courses = rs.getInt("total_courses");
                                        %>

                                        <div class="card shadow mb-3">
                                            <div class="row g-0 align-items-center">

                                                <div class="col-md-2 text-center p-2">
                                                    <img src="../images/default_profile.png"
                                                         style="width:70px;height:70px;border-radius:50%;object-fit:cover;">
                                                </div>

                                                <div class="col-md-7">
                                                    <div class="card-body py-2">
                                                        <h6 class="mb-1"><%=teacher%></h6>
                                                        <p class="text-muted small mb-0">
                                                            Courses: <%=courses%>
                                                        </p>
                                                    </div>
                                                </div>

                                                <div class="col-md-3 text-center">
                                                    <button class="btn btn-sm btn-primary">
                                                        View Profile
                                                    </button>
                                                </div>

                                            </div>
                                        </div>

                                        <%
                                        }

                                        }catch(Exception e){
                                        out.println(e.getMessage());
                                        }
                                        %>

                                        </div>
                                        </div>
                        
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
                     <%
        }
        }catch(Exception e){
            PrintWriter pw=response.getWriter();
            pw.println(e.getMessage());
        }
                          
        %>  
</body>
